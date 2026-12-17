#!/usr/bin/env bash
set -euo pipefail

REGION="${AWS_REGION:-us-east-1}"
DATABASE="${GLUE_DATABASE:-raw_ecommerce_db}"

echo "Checking AWS identity..."
aws sts get-caller-identity

echo "Checking Glue tables..."
aws glue get-tables \
  --region "$REGION" \
  --database-name "$DATABASE" \
  --query 'TableList[].Name' \
  --output table

echo "AWS checks completed."
