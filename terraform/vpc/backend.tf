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

provider "aws" {
    region = var.aws_region
    profile = var.aws_profile
}