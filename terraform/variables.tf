variable "aws_profile" {
  description = "AWS CLI profile name"
  type        = string
  default     = "menta"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_tag" {
  description = "Default Project tag value"
  type        = string
  default     = "menta"
}

variable "state_bucket" {
  description = "S3 bucket for Terraform remote state"
  type        = string
  default     = "tfstate-nmin-sandbox"
}

variable "domain" {
  description = "Primary domain (e.g., example.com)"
  type        = string
  default     = "nmin.jp"
}

variable "media_bucket" {
  description = "S3 bucket name for WordPress media"
  type        = string
  default     = "wordpress-s3-menta"
}

variable "iam_tag_key" {
  description = "Tag key for IAM resources"
  type        = string
  default     = "ec2_ssm_role_wordpress"
}

variable "acm_name_tag" {
  description = "Tag value for ACM certificate Name"
  type        = string
  default     = "nmin-jp-acm"
}

variable "rds_admin_username" {
  description = "Admin username for RDS (stored in Secrets Manager)"
  type        = string
  default     = "admin"
}

variable "rds_admin_password" {
  description = "Admin password for RDS (stored in Secrets Manager)"
  type        = string
  default     = "dummypassword"
  sensitive   = true
}

variable "rds_admin_db_name" {
  description = "Initial database name for RDS (stored in Secrets Manager)"
  type        = string
  default     = "wordpress"
}
