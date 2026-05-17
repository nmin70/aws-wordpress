# ============================================================
# Outputs
# ============================================================
# VPC
output "vpc" {
  description = "Information about VPC"
  value = {
    id                     = aws_vpc.vpc.id
    cidr_block             = aws_vpc.vpc.cidr_block
    default_route_table_id = aws_vpc.vpc.default_route_table_id
  }
}


# Subnets
output "subnets" {
  description = "Information about subnets"
  value = {
    public = {
      "${var.project_tag}-public-subnet-1a" = {
        id = aws_subnet.public-subnet-1a.id
      }
      "${var.project_tag}-public-subnet-1c" = {
        id = aws_subnet.public-subnet-1c.id
      }
    }
    private = {
      "${var.project_tag}-private-subnet-1a" = {
        id = aws_subnet.private-subnet-1a.id
      }
      "${var.project_tag}-private-subnet-1c" = {
        id = aws_subnet.private-subnet-1c.id
      }
    }
  }
}



