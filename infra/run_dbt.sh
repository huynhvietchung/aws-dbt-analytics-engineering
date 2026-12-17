#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$HOME/dbt-venv/bin/activate"

cd "$ROOT_DIR/dbt"

echo "Checking dbt connection..."
dbt debug

echo "Running dbt models and tests..."
dbt build

echo "dbt pipeline completed."
