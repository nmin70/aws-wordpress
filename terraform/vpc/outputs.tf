#-----------------------------------
# Outputs
#-----------------------------------
output "vpc" {
    description = "Information about VPC"
    value = {
        id                      = aws_vpc.vpc.id
        cidr_block             = aws_vpc.vpc.cidr_block
        default_route_table_id = aws_vpc.vpc.default_route_table_id
    }
}


output "subnets" {
    description = "Information about subnets"
    value = {
        public = {
            "wordpress-public-subnet-1a" = {
                id               = aws_subnet.public-subnet-1a.id
            }
            "wordpress-public-subnet-1c" = {
                id               = aws_subnet.public-subnet-1c.id
            }
        }
        private = {
            "wordpress-private-subnet-1a" = {
                id               = aws_subnet.private-subnet-1a.id
            }
            "wordpress-private-subnet-1c" = {
                id               = aws_subnet.private-subnet-1c.id
            }
        }
    }
}



