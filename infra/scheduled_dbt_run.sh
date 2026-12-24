#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_DIR="${DBT_PROJECT_DIR:-$ROOT_DIR/dbt}"
PROFILE_DIR="${DBT_PROFILES_DIR:-$HOME/.dbt}"
LOG_GROUP="${DBT_LOG_GROUP:-/aws-dbt/scheduled-runs}"
LOG_STREAM="${DBT_LOG_STREAM:-$(hostname)}"

log() { printf '%s %s\n' "$(date -u +'%Y-%m-%dT%H:%M:%SZ')" "$*"; }

upload_log() {
  local status="$1"; local message="$2"
  if command -v aws >/dev/null 2>&1 && [[ -n "${AWS_REGION:-}" ]]; then
    local sequence_token
    sequence_token="$(aws logs describe-log-streams --region "$AWS_REGION" --log-group-name "$LOG_GROUP" --log-stream-name-prefix "$LOG_STREAM" --query 'logStreams[0].uploadSequenceToken' --output text 2>/dev/null || true)"
    if [[ "$sequence_token" == "None" || -z "$sequence_token" ]]; then
      aws logs create-log-stream --region "$AWS_REGION" --log-group-name "$LOG_GROUP" --log-stream-name "$LOG_STREAM" 2>/dev/null || true
      sequence_token=""
    fi
    local event="[{\"timestamp\":$(($(date +%s)*1000)),\"message\":\"${status}: ${message}\"}]"
    if [[ -n "$sequence_token" ]]; then
      aws logs put-log-events --region "$AWS_REGION" --log-group-name "$LOG_GROUP" --log-stream-name "$LOG_STREAM" --sequence-token "$sequence_token" --log-events "$event" >/dev/null 2>&1 || true
    else
      aws logs put-log-events --region "$AWS_REGION" --log-group-name "$LOG_GROUP" --log-stream-name "$LOG_STREAM" --log-events "$event" >/dev/null 2>&1 || true
    fi
  fi
}

finish() {
  local code=$?
  if (( code == 0 )); then
    log 'dbt build completed successfully'
    upload_log SUCCESS 'dbt build completed successfully'
  else
    log "dbt build failed with exit code $code"
    upload_log FAILURE "dbt build failed with exit code $code"
  fi
  exit "$code"
}
trap finish EXIT

if [[ ! -x "$HOME/dbt-venv/bin/dbt" ]]; then
  echo 'dbt executable not found at ~/dbt-venv/bin/dbt' >&2
  exit 127
fi
if [[ ! -f "$PROFILE_DIR/profiles.yml" ]]; then
  echo "dbt profile missing: $PROFILE_DIR/profiles.yml" >&2
  exit 2
fi

source "$HOME/dbt-venv/bin/activate"
cd "$PROJECT_DIR"
log "Starting dbt build in $PROJECT_DIR"
dbt debug --profiles-dir "$PROFILE_DIR"
dbt build --profiles-dir "$PROFILE_DIR"
