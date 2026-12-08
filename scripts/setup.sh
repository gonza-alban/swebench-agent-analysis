#!/usr/bin/env bash
# Create the local .venv with uv and register a Jupyter kernel.
set -euo pipefail
cd "$(dirname "$0")/.."

if ! command -v uv >/dev/null 2>&1; then
  echo "uv is not installed. Install it from https://docs.astral.sh/uv/ and retry."
  exit 1
fi

uv sync
uv run python -m ipykernel install --user --name=swebench-analysis --display-name="Python (swebench-analysis)"

echo
echo "Environment ready."
echo "1. Place the CSV files in data/ (see README)."
echo "2. Open the notebook with: uv run jupyter lab swebench_analysis.ipynb"
echo "   Kernel: Python (swebench-analysis)"
