#!/bin/bash
set -e

DOCS_BUCKET=$1
REGION=${2:-us-east-1}

if [ -z "$DOCS_BUCKET" ]; then
  echo "Usage: bash infra/deploy_docs.sh <s3-docs-bucket-name> [region]"
  exit 1
fi

echo "=== 1. Generating static dbt Docs ==="
cd dbt
dbt docs generate --static

echo "=== 2. Uploading to S3 Bucket: s3://${DOCS_BUCKET}/index.html ==="
aws s3 cp target/static_index.html "s3://${DOCS_BUCKET}/index.html" \
  --content-type "text/html" \
  --region "$REGION"

echo "=== 3. Generating Presigned URL (valid 24 hours) ==="
aws s3 presign "s3://${DOCS_BUCKET}/index.html" \
  --expires-in 86400 \
  --region "$REGION"
