# ============================================================
# Data sources
# ============================================================
# Remote state
data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket  = var.state_bucket
    key     = var.state_key
    region  = var.aws_region
    profile = var.aws_profile
  }
}

# IAM managed policies
data "aws_iam_policy" "ec2_ssm_policy" {
  name = "AmazonSSMManagedInstanceCore"
}

data "aws_iam_policy" "cloudwatch_agent_policy" {
  name = "CloudWatchAgentServerPolicy"
}

data "aws_iam_policy" "secretsmanager_policy" {
  name = "SecretsManagerReadWrite"
}

# DNS zone
data "aws_route53_zone" "route53_zone" {
  name = var.domain
}
