# ─────────────────────────────────────────────────────────────────────────────
# INTENTIONALLY INSECURE IAM — DevSecOps demo
#
# Checkov findings expected:
#   CKV_AWS_40  — IAM policy has wildcard action (Action: "*")
#   CKV_AWS_1   — IAM policy allows full admin access
#   CKV2_AWS_40 — IAM policy attached directly to user (not via group/role)
# ─────────────────────────────────────────────────────────────────────────────

# VULNERABILITY: IAM user created (should use roles/SSO instead)
resource "aws_iam_user" "app_user" {
  name = "devsecops-demo-app-user"
  # VULNERABILITY: no permissions boundary
}

# VULNERABILITY: wildcard policy — grants full AWS access to everything
resource "aws_iam_policy" "app_policy" {
  name        = "devsecops-demo-full-access"
  description = "Application policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "*" # VULNERABILITY: full admin — should be least-privilege
        Resource = "*" # VULNERABILITY: all resources — no scope
      }
    ]
  })
}

# VULNERABILITY: policy attached directly to user (not via group/role)
resource "aws_iam_user_policy_attachment" "app_attach" {
  user       = aws_iam_user.app_user.name
  policy_arn = aws_iam_policy.app_policy.arn
}

# VULNERABILITY: access key created for IAM user — long-lived static credentials
resource "aws_iam_access_key" "app_key" {
  user = aws_iam_user.app_user.name
  # Static access keys are a security risk:
  # - No automatic rotation
  # - If leaked, valid indefinitely until manually revoked
  # - Should use IAM roles with STS AssumeRole instead
}
