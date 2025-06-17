#-----------------------------------
# Route Table (Public)
#-----------------------------------
# route-igw
resource "aws_route_table" "public-rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name        = "wordpress-route-igw"
  }
}
#-----------------------------------
# Route Table (Private)
#-----------------------------------
# private
resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "10.0.0.0/16"  
    gateway_id = "local"       
  }

  tags = {
    Name        = "wordpress-route-private"
  }
}

#-----------------------------------
# Default Route Table
#-----------------------------------
# default
resource "aws_default_route_table" "default-rt" {
  default_route_table_id = aws_vpc.vpc.default_route_table_id
  
  tags = {
    Name        = "wordpress-default-rt"
  }
}
