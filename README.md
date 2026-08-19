# devsecops-infra

Intentionally insecure Terraform infrastructure — DevSecOps demo.

## What's broken (Checkov will find these)

| File | Checkov Check | Issue |
|------|--------------|-------|
| `s3.tf` | CKV_AWS_19, CKV_AWS_20, CKV2_AWS_6 | Public ACL, no encryption, no public access block |
| `security_group.tf` | CKV_AWS_24, CKV_AWS_25 | SSH/RDP/all-ports open to 0.0.0.0/0 |
| `iam.tf` | CKV_AWS_40, CKV2_AWS_40 | Wildcard IAM policy, IAM user with static key |
| `rds.tf` | CKV_AWS_16, CKV_AWS_17, CKV_AWS_133 | Public RDS, no encryption, hardcoded password |

## Pipeline

- **PR** → Checkov scans `infra/` → posts findings as PR comment → blocks merge
- **main** → Terraform plan (dry-run, no apply)
