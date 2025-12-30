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
