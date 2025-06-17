#-----------------------------------
# VPCのリモートステート参照
#-----------------------------------
data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket  = "your-terraform-state-bucket"
    key     = "wordpress/vpc/wordpress_vpc.tfstate"
    region  = "us-east-1"
    profile = "your-aws-profile"
  }
}

#-----------------------------------
# EC2 SSM ポリシー
#-----------------------------------
data "aws_iam_policy" "ec2_ssm_policy" {
  name = "AmazonSSMManagedInstanceCore"
}

#-----------------------------------
# cloudwatch agent ポリシー
#-----------------------------------
data "aws_iam_policy" "cloudwatch_agent_policy" {
  name = "CloudWatchAgentServerPolicy"
}

#-----------------------------------
# シークレットマネージャー ポリシー
#-----------------------------------
data "aws_iam_policy" "secretsmanager_policy" {
  name = "SecretsManagerReadWrite"
}

#-----------------------------------
# Route53 ホストゾーン参照
#-----------------------------------
data "aws_route53_zone" "route53_zone" {
  name = "your-domain.com"
}
