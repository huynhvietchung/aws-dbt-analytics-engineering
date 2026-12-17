#!/usr/bin/env bash
set -euo pipefail

python3 -m venv "$HOME/dbt-venv"
source "$HOME/dbt-venv/bin/activate"

python -m pip install --upgrade pip
python -m pip install "dbt-core==1.12.8" "dbt-athena==1.11.3"

dbt --version
