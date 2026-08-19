# ElastiCache Redis cluster — intentionally insecure for Checkov demo
# Checkov violations:
#   CKV_AWS_191 - encryption at rest not enabled
#   CKV_AWS_28  - backup/snapshot retention disabled
#   CKV2_AWS_50 - automatic minor version upgrade disabled
#   CKV_AWS_31  - no auth token (no password on Redis)

resource "aws_elasticache_cluster" "demo_cache" {
  cluster_id           = "demo-cache"
  engine               = "redis"
  node_type            = "cache.t3.micro"
  num_cache_nodes      = 1
  parameter_group_name = "default.redis7"
  port                 = 6379

  # CHECKOV VIOLATION: no encryption at rest
  # at_rest_encryption_enabled = true  # ← should be enabled

  # CHECKOV VIOLATION: no encryption in transit
  # transit_encryption_enabled = true  # ← should be enabled

  # CHECKOV VIOLATION: snapshots disabled (no backup)
  snapshot_retention_limit = 0

  # CHECKOV VIOLATION: automatic minor version upgrade disabled
  auto_minor_version_upgrade = false

  # CHECKOV VIOLATION: deployed without a subnet group (publicly reachable)
  # subnet_group_name = aws_elasticache_subnet_group.private.name

  tags = {
    Environment = "demo"
    ManagedBy   = "terraform"
  }
}
