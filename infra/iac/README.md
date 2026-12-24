# Week 3: Scheduled dbt + IaC

This folder contains the Week 3 automation implementation prepared for the Learner Lab. It runs the repository's dbt build on one `t3.micro` EC2 instance, uses the pre-created `LabInstanceProfile`, writes execution logs to `/aws-dbt/scheduled-runs`, and keeps no inbound ports open.

## What was verified in Learner Lab

- AWS account: `015803527569` (Learner Lab assumed role for student 24110009).
- Region: `us-east-1`.
- Existing S3 buckets: `dbt-athena-raw-24110009-24110020`, `dbt-athena-marts-24110009-24110020`, `dbt-athena-results-24110009-24110020`, and `dbt-athena-docs-24110009-24110020`.
- Existing Glue databases include `raw_ecommerce_db` and `olist_analytics`.
- Existing project reproduction on `main`: **4 view models and 16 data tests; PASS=20, WARN=0, ERROR=0**. This is the observed result for the current `main` checkout.
- No project EC2 instances or `/aws-dbt/scheduled-runs` log group existed at inspection time.

## Files

- `scheduled_dbt_run.sh`: validates the dbt profile, runs `dbt debug` and `dbt build`, and sends a success/failure summary to CloudWatch Logs.
- `template.yaml`: creates the log group, egress-only security group, and one Amazon Linux 2023 `t3.micro` using `LabInstanceProfile`; user data installs dbt, configures the existing repo profile and Athena buckets, and schedules a daily 02:00 UTC run.
- `.github/workflows/dbt_ci.yml`: performs a credential-free dbt parse and shell syntax check.

## Deploy

Choose the default VPC and one of its subnets in `us-east-1`. For example, list them first:

```bash
aws ec2 describe-vpcs --filters Name=isDefault,Values=true --query 'Vpcs[].VpcId' --output text
aws ec2 describe-subnets --filters Name=default-for-az,Values=true --query 'Subnets[].{Vpc:VpcId,Subnet:SubnetId,Az:AvailabilityZone}' --output table
```

Deploy the stack with the actual VPC and subnet IDs:

```bash
aws cloudformation deploy \
  --template-file template.yaml \
  --stack-name aws-dbt-week3-automation \
  --capabilities CAPABILITY_IAM \
  --parameter-overrides VpcId=vpc-REPLACE SubnetId=subnet-REPLACE
```

The template uses the existing bucket names from the lab as parameter defaults. Keep the stack in the same lab account and region. Cloud-init may take several minutes to install dbt and the CloudWatch agent.

## Verify

```bash
aws cloudformation describe-stacks --stack-name aws-dbt-week3-automation --query 'Stacks[0].StackStatus' --output text
aws ec2 describe-instances --filters Name=tag:Name,Values=aws-dbt-scheduled-worker --query 'Reservations[].Instances[].[InstanceId,State.Name,InstanceType]' --output table
aws logs describe-log-groups --log-group-name-prefix /aws-dbt/scheduled-runs --query 'logGroups[].logGroupName' --output table
```

To inspect boot setup, read `/var/log/cloud-init-output.log` through Systems Manager Session Manager if the lab role permits it. The schedule runs at 02:00 UTC daily; the first successful log entry appears after its first scheduled run.

## Cleanup

At the end of the lab exercise, remove only this stack:

```bash
aws cloudformation delete-stack --stack-name aws-dbt-week3-automation
aws cloudformation wait stack-delete-complete --stack-name aws-dbt-week3-automation
```

The repository branch `feat/week3-automation-iac` was not present on GitHub during this session, so these source files were not pushed. The template was deployed directly from the validated local copy to stack `aws-dbt-week3-automation`; the stack completed, EC2 `i-049ed81c080da0f7e` is running as `t3.micro`, and SSM reports the instance online. The EC2 bootstrap script, active `crond`, and CloudWatch agent were confirmed in cloud-init output. An SSM-triggered dbt build completed with **PASS=37, WARN=0, ERROR=0** (3 table models, 6 view models, 28 data tests). A second dbt build was redirected to the CloudWatch agent log file, and the stream `i-049ed81c080da0f7e` contains the successful **PASS=37, WARN=0, ERROR=0** result.



