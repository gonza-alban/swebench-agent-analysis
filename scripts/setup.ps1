# Create the local .venv with uv and register a Jupyter kernel.
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")

if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
    Write-Error "uv is not installed. Install it from https://docs.astral.sh/uv/ and retry."
}

uv sync
uv run python -m ipykernel install --user --name=swebench-analysis --display-name="Python (swebench-analysis)"

Write-Host ""
Write-Host "Environment ready."
Write-Host "1. Place the CSV files in data/ (see README)."
Write-Host "2. Open the notebook with: uv run jupyter lab swebench_analysis.ipynb"
Write-Host "   Kernel: Python (swebench-analysis)"
