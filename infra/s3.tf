# ─────────────────────────────────────────────────────────────────────────────
# INTENTIONALLY INSECURE S3 configuration — DevSecOps demo
#
# Checkov findings expected:
#   CKV_AWS_19  — S3 bucket is not encrypted at rest
#   CKV_AWS_20  — S3 bucket has public ACL
#   CKV_AWS_52  — S3 bucket MFA delete not enabled
#   CKV_AWS_145 — S3 bucket not encrypted with customer-managed key
#   CKV2_AWS_6  — S3 public access block not configured
#   CKV2_AWS_61 — S3 bucket lifecycle not configured
#   CKV2_AWS_62 — S3 event notifications not enabled
# ─────────────────────────────────────────────────────────────────────────────

resource "aws_s3_bucket" "app_data" {
  bucket = "devsecops-demo-app-data"

  # VULNERABILITY: tags missing — no ownership or classification
}

# VULNERABILITY: public read ACL — anyone on the internet can list and read objects
resource "aws_s3_bucket_acl" "app_data_acl" {
  bucket = aws_s3_bucket.app_data.id
  acl    = "public-read"
}

# VULNERABILITY: versioning disabled — no protection against accidental deletion
resource "aws_s3_bucket_versioning" "app_data" {
  bucket = aws_s3_bucket.app_data.id
  versioning_configuration {
    status = "Disabled"
  }
}

# VULNERABILITY: no server-side encryption configured
# A compliant config would add:
# resource "aws_s3_bucket_server_side_encryption_configuration" ...

# VULNERABILITY: public access block not configured — bucket is world-readable
# A compliant config would add:
# resource "aws_s3_bucket_public_access_block" {
#   block_public_acls       = true
#   block_public_policy     = true
#   ignore_public_acls      = true
#   restrict_public_buckets = true
# }

resource "aws_s3_bucket" "logs" {
  bucket = "devsecops-demo-logs"
  # VULNERABILITY: log bucket itself has no encryption or access controls
}
