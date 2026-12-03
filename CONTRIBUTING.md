# How we work

## 1. Work plan: one Issue per part

| Issue | Branch | Owner |
|---|---|---|
| Part 0 — Audit, merge and prepare the data | `part0-data-audit` | `<member>` |
| Part 1 — Exploratory data analysis | `part1-eda` | `<member>` |
| Part 2 — Classification | `part2-classification` | `<member>` |
| Part 3 — Feature selection | `part3-feature-selection` | `<member>` |
| Part 4 — Clustering | `part4-clustering` | `<member>` |
| Report | `report` | `<member>` |
| Bonus B — MLflow tracking (optional) | `bonus-mlflow` | `<member>` |

The owner **proposes the approach first** (as a comment in the Issue); the rest of the group reviews and discusses it before or during implementation.

## 2. Branches

- **Nobody commits directly to `main`.** `main` is protected and only changes through Pull Requests.
- One branch per task, named after the Issue: `part3-feature-selection`, `fix-duplicate-merge`, ...
- Keep your branch up to date before opening a PR:
  ```bash
  git checkout main && git pull
  git checkout part3-feature-selection && git merge main
  ```

## 3. Commit messages

Explain **what** changed and **why**, in the imperative:

```
Part 1: add confidence intervals to resolution rate by mode

Without intervals we cannot say if the differences between modes
are real or just noise. We use Wilson intervals because they work
better than the normal approximation with small samples.
```

Avoid messages such as `update`, `fix`, `changes`.

## 4. Pull Requests and review

1. Open a PR from your branch to `main` using the template; link the Issue (`Closes #3`).
2. **Another member** reviews it and must leave **at least one real comment** (a question, a correction or a suggestion).
3. The author answers or changes the code; the reviewer approves; then merge.
4. Notebook conflicts: run *Restart & Run All* after merging and commit the result.

## 5. Notebook rules

- The notebook must run **top to bottom with a fresh kernel**.
- Use `RANDOM_STATE` for anything random.
- Every non-trivial data decision goes into a `Decision` markdown cell and into the decision log of the notebook (section 0.9).
- Clear heavy outputs before committing if they make the diff unreadable; the final version is committed with outputs.

## 6. Fresh-clone test (before submission)

```bash
cd /tmp && git clone <repo-url> fresh-test && cd fresh-test
conda env remove -n swebench-analysis -y     # start from zero
conda env create -f environment.yml
conda activate swebench-analysis
cp <path>/swebench_lite_runs_*.csv data/
jupyter nbconvert --to notebook --execute swebench_analysis.ipynb
```

Write down anything that failed; it goes into the reflection section of the report.
