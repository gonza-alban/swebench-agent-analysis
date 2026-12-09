# What makes an AI coding agent succeed?

**Data analysis and machine learning on SWE-bench Lite** · *Tools for AI Signal Processing* — Master's Degree Programme in Applications of AI to Industry and Communications

Group members: `Gonzalo Albán Recalde`, `José Manuel Pandelo`

---

## 1. The problem

An LLM-based coding agent (**mini-swe-agent** powered by **Claude Haiku 4.5**) attempted to fix
300 real GitHub issues from **SWE-bench Lite** under three experimental conditions:

| Mode | Description |
|---|---|
| `offline` | The agent works only with the repository |
| `online` | The agent may search the web |
| `online_as_offline` | Control condition |

Each attempt (*run*) was recorded with timing, token, cost and step metrics, and its patch was evaluated
by the official SWE-bench harness (`resolved` = True/False).

**Research question:** *What is associated with a run resolving an issue, can we predict it, and does web access really matter?*

The analysis is organised in five parts:

| Part | Content |
|---|---|
| 0 | Data audit, merge and preparation |
| 1 | Exploratory data analysis (with confidence intervals and paired tests) |
| 2 | Classification of `resolved` (feature policy, grouped CV, leakage checks) |
| 3 | Feature selection (filter / embedded / wrapper / permutation) |
| 4 | Clustering of execution profiles (K-Means + second algorithm, PCA) |

## 2. Repository structure

```
.
├── swebench_analysis.ipynb      # Main notebook: runs top to bottom with a fresh kernel
├── data/                        # Put the CSV files here (NOT committed, see below)
│   └── .gitkeep
├── report/
│   ├── main.tex                 # Report source (LaTeX)
│   ├── report.pdf               # Compiled report (final version)
│   └── figures/                 # Figures exported from the notebook
├── .github/                     # Issue and Pull Request templates
├── CONTRIBUTING.md              # Branch, commit and review rules
├── environment.yml              # Conda environment (Python 3.12 + requirements.txt)
├── requirements.txt             # Pinned library versions
├── pyproject.toml               # Same deps for uv
├── uv.lock                      # Locked uv resolution (reproducible installs)
├── scripts/
│   ├── setup.sh                 # Unix: uv sync + Jupyter kernel
│   └── setup.ps1                # Windows: uv sync + Jupyter kernel
├── docker-compose.yml           # Bonus B: MLflow UI on :5000
├── docker/mlflow/               # Dockerfile + entrypoint for the UI
└── .gitignore
```

## 3. Data

The data files are **not committed** to the repository. Obtain them from the course platform (Blackboard) and place them exactly here:

```
data/swebench_lite_runs_I.csv
data/swebench_lite_runs_II.csv
```

The variables are described in `metrics.md` (course material). Note that the files contain
columns that are not documented there; see the decision log in the notebook (section 0.9)

## 4. How to reproduce the results

You can use **either** Conda or **uv**. Both install Python 3.12 and the same pinned libraries.

### Option A — Conda

Requirements: **Miniconda** (or Anaconda) and `git`.

```bash
# 1. Clone the repository
git clone https://github.com/gonza-alban/swebench-agent-analysis.git
cd swebench-agent-analysis

# 2. Create the Conda environment (Python 3.12 + pinned libraries)
conda env create -f environment.yml

# 3. Activate it
conda activate swebench-analysis

# 4. Place the two CSV files in data/ (see section 3)

# 5. Run the notebook from top to bottom
jupyter lab swebench_analysis.ipynb      # Kernel > Restart Kernel and Run All Cells
# or, headless:
jupyter nbconvert --to notebook --execute swebench_analysis.ipynb --output swebench_analysis.ipynb
```

### Option B — uv (lockfile)

Requirements: [uv](https://docs.astral.sh/uv/) and `git`.

```bash
git clone https://github.com/gonza-alban/swebench-agent-analysis.git
cd swebench-agent-analysis

# Unix / macOS
./scripts/setup.sh

# Windows (PowerShell)
./scripts/setup.ps1

# Place the two CSV files in data/ (see section 3), then:
uv run jupyter lab swebench_analysis.ipynb
# or, headless:
uv run jupyter nbconvert --to notebook --execute swebench_analysis.ipynb --output swebench_analysis.ipynb
```

`uv.lock` pins the full dependency tree so installs stay reproducible across machines.

All random procedures use `RANDOM_STATE = 42`, so the results are deterministic.

### Optional: MLflow experiment tracking (Bonus B)

After running the Bonus B notebook cells (they create local `mlflow.db` + `mlruns/`):

```bash
# Option A — Docker Compose (recommended; same MLflow 3.18 as requirements.txt)
docker compose up --build mlflow
# → http://127.0.0.1:5000  (experiment: swebench-classification)

# Option B — local install
mlflow ui --backend-store-uri sqlite:///mlflow.db     # then open http://127.0.0.1:5000
```

`mlflow.db` and `mlruns/` stay local and gitignored; only the exported `runs.csv` and a screenshot go into the report.

## 5. How we work

See [CONTRIBUTING.md](CONTRIBUTING.md): one Issue per part, one branch per task, no direct commits to `main`, and every Pull Request reviewed by another member.

## 6. Use of AI tools

See the AI-use statement in the appendix of the report.
