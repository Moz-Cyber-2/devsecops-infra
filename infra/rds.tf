# ─────────────────────────────────────────────────────────────────────────────
# INTENTIONALLY INSECURE RDS — DevSecOps demo
#
# Checkov findings expected:
#   CKV_AWS_16  — RDS instance is not encrypted at rest
#   CKV_AWS_17  — RDS instance is publicly accessible
#   CKV_AWS_118 — RDS instance does not have enhanced monitoring enabled
#   CKV_AWS_129 — RDS instance does not log connections
#   CKV_AWS_133 — RDS instance does not have deletion protection enabled
#   CKV2_AWS_60 — RDS multi-AZ not enabled
# ─────────────────────────────────────────────────────────────────────────────

resource "aws_db_instance" "app_db" {
  identifier        = "devsecops-demo-db"
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.micro"
  allocated_storage = 20

  db_name  = "appdb"
  username = "admin"
  password = "SuperSecret123!" # VULNERABILITY: hardcoded password in IaC

  # VULNERABILITY: database is publicly accessible from the internet
  publicly_accessible = true

  # VULNERABILITY: no encryption at rest
  storage_encrypted = false

  # VULNERABILITY: automated backups disabled — no recovery point
  backup_retention_period = 0

  # VULNERABILITY: no deletion protection — `terraform destroy` wipes the DB
  deletion_protection = false

  # VULNERABILITY: not multi-AZ — single point of failure
  multi_az = false

  # No enhanced monitoring (monitoring_interval = 0 by default)
  # No performance insights
  # No CloudWatch logs export
}
