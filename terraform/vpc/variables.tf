# ============================================================
# Core
# ============================================================
variable "project_tag" {
  description = "Project tag"
  type        = string
}

# ============================================================
# VPC
# ============================================================
variable "cidr_block" {
  description = "VPC CIDR block"
  type        = string
}

# ============================================================
# Subnets
# ============================================================
variable "public_subnet_1a_cidr" {
  description = "Public subnet CIDR in AZ 1a"
  type        = string
}

variable "public_subnet_1c_cidr" {
  description = "Public subnet CIDR in AZ 1c"
  type        = string
}

variable "private_subnet_1a_cidr" {
  description = "Private subnet CIDR in AZ 1a"
  type        = string
}

variable "private_subnet_1c_cidr" {
  description = "Private subnet CIDR in AZ 1c"
  type        = string
}

# ============================================================
# Availability zones
# ============================================================
variable "az_1a" {
  description = "Availability Zone for 1a resources"
  type        = string
}

variable "az_1c" {
  description = "Availability Zone for 1c resources"
  type        = string
}