# ============================================================
# Core
# ============================================================
variable "project_tag" {
  description = "Default Project tag value"
  type        = string
}

# ============================================================
# AWS provider
# ============================================================
variable "aws_profile" {
  description = "AWS CLI profile name"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

# ============================================================
# AWS state
# ============================================================
variable "state_bucket" {
  description = "S3 bucket for Terraform remote state"
  type        = string
}

variable "state_key" {
  description = "S3 bucket key for Terraform remote state"
  type        = string
}

# ============================================================
# DNS / certificate
# ============================================================
variable "domain" {
  description = "Primary domain (e.g., example.com)"
  type        = string
}

variable "acm_name_tag" {
  description = "Tag value for ACM certificate Name"
  type        = string
}

# ============================================================
# Compute / EC2
# ============================================================
# AMI
variable "amazonlinux_ami" {
  description = "SSM parameter path for Amazon Linux 2023 AMI"
  type        = string
}

# Instance
variable "ec2_instance_type" {
  description = "EC2 instance type (e.g., t2.micro)"
  type        = string
}

variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number
}

variable "root_volume_size" {
  description = "Root volume size in GB"
  type        = number
}

variable "root_volume_type" {
  description = "Root volume type (e.g., gp3)"
  type        = string
}

variable "ec2_user" {
  description = "ec2 user"
  type        = string
}
# ============================================================
# WordPress
# ============================================================
variable "media_bucket" {
  description = "S3 bucket name for WordPress media"
  type        = string
}
variable "wp_user" {
  description = "Wordpress user"
  type        = string
}

# ============================================================
# RDS
# ============================================================
variable "rds_admin_username" {
  description = "Admin username for RDS (stored in Secrets Manager)"
  type        = string
  sensitive   = true
}

variable "rds_admin_password" {
  description = "Admin password for RDS (stored in Secrets Manager)"
  type        = string
  sensitive   = true
}

variable "rds_admin_db_name" {
  description = "Initial database name for RDS (stored in Secrets Manager)"
  type        = string
}

variable "rds_engine" {
  description = "RDS engine (e.g., mysql)"
  type        = string
}

variable "rds_engine_version" {
  description = "RDS engine version (e.g., 8.0)"
  type        = string
}

variable "rds_instance_class" {
  description = "RDS instance class (e.g., db.t3.micro)"
  type        = string
}

variable "rds_allocated_storage" {
  description = "RDS allocated storage in GB"
  type        = number
}

variable "rds_storage_tupe" {
  description = "RDS storage type (e.g., gp2)"
  type        = string
}

variable "rds_snapshot_retention_period" {
  description = "RDS snapshot retention period in days"
  type        = number
}

# ============================================================
# Observability
# ============================================================
variable "cloudwatch_log_groups" {
  description = "CloudWatch Log Groups configuration"
  type = map(object({
    name      = string
    retention = number
    tag_name  = string
  }))
}

# ============================================================
# Ansible
# ============================================================
variable "ansible_ssm_bucket" {
  description = "S3 bucket name for ansible ssm"
  type        = string
}
variable "rds_wp_password" {
  description = "rds wordpress password"
  type        = string
}
