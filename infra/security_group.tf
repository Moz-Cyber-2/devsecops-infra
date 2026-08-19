# ─────────────────────────────────────────────────────────────────────────────
# INTENTIONALLY INSECURE Security Group — DevSecOps demo
#
# Checkov findings expected:
#   CKV_AWS_24  — Security group allows SSH from 0.0.0.0/0
#   CKV_AWS_25  — Security group allows RDP from 0.0.0.0/0
#   CKV_AWS_260 — Security group allows HTTP from 0.0.0.0/0 (port 80)
#   CKV2_AWS_5  — Security group not attached to a resource
# ─────────────────────────────────────────────────────────────────────────────

resource "aws_security_group" "app_sg" {
  name        = "devsecops-demo-app-sg"
  description = "Security group for demo app"

  # VULNERABILITY: SSH open to the entire internet
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # should be a specific IP range
  }

  # VULNERABILITY: RDP open to the entire internet
  ingress {
    description = "RDP"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # VULNERABILITY: unrestricted inbound on all ports from anywhere
  ingress {
    description = "All traffic"
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # VULNERABILITY: unrestricted outbound — all protocols, all ports
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
