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
    bucket         = "tfstate-nmin-sandbox"
    key            = "wordpress/vpc/wordpress_vpc.tfstate"
    region         = "us-east-1"
    profile        = "menta"
    encrypt        = true
  }
}

#-----------------------------------
# AWSプロバイダーの設定
#-----------------------------------
provider "aws" {
    region = "us-east-1"
    profile = "menta"
    default_tags {
        tags = {
            Project = "menta"
        }
    }
}