data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket  = "your-terraform-state-bucket"  # TODO: Change this
    key     = "wordpress/vpc/wordpress_vpc.tfstate"
    region  = "us-east-1"  # TODO: Change this
    profile = "your-aws-profile"  # TODO: Change this
  }
}

data "aws_iam_policy" "ec2_ssm_policy" {
  name = "AmazonSSMManagedInstanceCore"
}

data "aws_iam_policy" "cloudwatch_agent_policy" {
  name = "CloudWatchAgentServerPolicy"
}

data "aws_iam_policy" "secretsmanager_policy" {
  name = "SecretsManagerReadWrite"
}

data "aws_route53_zone" "route53_zone" {
  name = "your-domain.com"  # TODO: Change this
}
