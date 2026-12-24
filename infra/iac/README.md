# Week 3: Scheduled dbt + IaC

This folder contains the Week 3 automation implementation for the AWS Academy Learner Lab. It runs the repository dbt build on one t3.micro EC2 instance using the pre-created LabInstanceProfile, sends execution logs to /aws-dbt/scheduled-runs, and keeps inbound ports closed.

## Verified deployment

- AWS account: 015803527569; region: us-east-1.
- CloudFormation stack: aws-dbt-week3-automation (CREATE_COMPLETE).
- EC2 instance: i-049ed81c080da0f7e (running, t3.micro; Systems Manager online).
- Schedule: daily at 02:00 UTC using cron.
- CloudWatch log group: /aws-dbt/scheduled-runs, 7-day retention.
- SSM-triggered dbt build: 3 table models, 6 view models, 28 data tests; PASS=37, WARN=0, ERROR=0.
- A second successful run was confirmed in the CloudWatch stream for the EC2 instance.

The earlier main-branch reproduction produced PASS=20 (4 view models and 16 tests); that is a separate baseline result. The deployed EC2 run produced PASS=37.

## Files

- ../scheduled_dbt_run.sh: validates the dbt profile, runs dbt debug and dbt build, and reports the outcome to CloudWatch Logs.
- template.yaml: provisions the log group, egress-only security group, and Amazon Linux 2023 t3.micro with LabInstanceProfile; installs dbt and configures the daily schedule.
- .github/workflows/dbt_ci.yml: runs a credential-free dbt parse and shell syntax check.

## Deploy

Select a default VPC and subnet in us-east-1, then deploy:

```bash
aws cloudformation deploy \
  --template-file infra/iac/template.yaml \
  --stack-name aws-dbt-week3-automation \
  --capabilities CAPABILITY_IAM \
  --parameter-overrides VpcId=vpc-REPLACE SubnetId=subnet-REPLACE
```

The template uses the existing lab S3 buckets as parameter defaults. Cloud-init may take several minutes to install dbt and the CloudWatch agent.

## Cleanup

At the end of the lab exercise, remove only this stack:

```bash
aws cloudformation delete-stack --stack-name aws-dbt-week3-automation
aws cloudformation wait stack-delete-complete --stack-name aws-dbt-week3-automation
```
