# Feature policy (Part 2)

For each column: **use / do not use / transform**, according to *when* its value is known.

- **Before the run**: known before the agent starts.
- **After the agent**: known when the agent finishes, before the tests run.
- **After the harness**: only known after the SWE-bench evaluation → never an input (leakage).

| Column / group | Known | Use? | Feature set | Reason |
|---|---|---|---|---|
| | | | A (pre-run) / B (+behaviour) | |
