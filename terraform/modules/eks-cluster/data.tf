# =============================================================================
# Data Sources
# =============================================================================

data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}

# Current AWS region
data "aws_region" "current" {}

# Resolve regional ami-id for bootstrap when worker_node_ami_id is empty.
# worker_node_ami_name should be the full EC2 name (Seaplane default); * is supported but most_recent can pick a newer match.
data "aws_ami" "worker_node" {
  count = var.worker_node_ami_id == "" && var.worker_node_ami_name != "" ? 1 : 0

  most_recent = true
  owners      = var.worker_node_ami_owners

  filter {
    name   = "name"
    values = [var.worker_node_ami_name]
  }

  filter {
    name   = "state"
    values = ["available"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}