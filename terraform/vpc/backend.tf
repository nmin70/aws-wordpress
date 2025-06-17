#-----------------------------------
# Terraformの設定
#-----------------------------------
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
    backend "s3" {
    bucket         = "your-terraform-state-bucket"
    key            = "wordpress/vpc/wordpress_vpc.tfstate"
    region         = "us-east-1"
    profile        = "your-aws-profile"
    encrypt        = true
  }
}

#-----------------------------------
# AWSプロバイダーの設定
#-----------------------------------
provider "aws" {
    region = "us-east-1"
    profile = "your-aws-profile"
    default_tags {
        tags = {
            Project = "your-project-name"
        }
    }
}