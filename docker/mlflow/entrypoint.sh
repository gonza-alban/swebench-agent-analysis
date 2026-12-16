#!/usr/bin/env bash
# Start the MLflow UI against the host-generated sqlite store.
# Notebook runs create absolute artifact paths (…/mlruns/…); rewrite them
# so they resolve inside this container where the repo is mounted at /mlflow.
set -euo pipefail

DB_SRC="${MLFLOW_DB:-/mlflow/mlflow.db}"
DB_RUNTIME="/tmp/mlflow.db"

if [[ ! -f "$DB_SRC" ]]; then
  echo "error: $DB_SRC not found."
  echo "Run the Bonus B notebook cells first (they create mlflow.db + mlruns/),"
  echo "then: docker compose up mlflow"
  exit 1
fi

cp "$DB_SRC" "$DB_RUNTIME"

python - <<'PY'
import re
import sqlite3

db = "/tmp/mlflow.db"
conn = sqlite3.connect(db)


def rewrite(path: str | None) -> str | None:
    if not path:
        return path
    m = re.search(r"(/mlruns(?:/.*)?)$", path)
    if m:
        return "/mlflow" + m.group(1)
    return path


updates = [
    ("experiments", "artifact_location"),
    ("runs", "artifact_uri"),
]
# MLflow 3 stores model artifact paths here when present
tables = {r[0] for r in conn.execute("SELECT name FROM sqlite_master WHERE type='table'")}
if "logged_models" in tables:
    updates.append(("logged_models", "artifact_location"))

for table, col in updates:
    rows = conn.execute(f"SELECT rowid, {col} FROM {table}").fetchall()
    for rowid, value in rows:
        new = rewrite(value)
        if new != value:
            conn.execute(f"UPDATE {table} SET {col} = ? WHERE rowid = ?", (new, rowid))

conn.commit()
conn.close()
print(f"Prepared tracking DB for container paths → {db}")
PY

echo "MLflow UI → http://127.0.0.1:5000  (experiment: swebench-classification)"
exec mlflow ui \
  --backend-store-uri "sqlite:///${DB_RUNTIME}" \
  --host 0.0.0.0 \
  --port 5000
