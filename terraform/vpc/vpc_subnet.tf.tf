# ============================================================
# Subnets
# ============================================================
# Public subnets
resource "aws_subnet" "public-subnet-1a" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_1a_cidr
  availability_zone       = var.az_1a
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_tag}-public-subnet-1a"
  }
}

resource "aws_subnet" "public-subnet-1c" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_1c_cidr
  availability_zone       = var.az_1c
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_tag}-public-subnet-1c"
  }
}

# Private subnets
resource "aws_subnet" "private-subnet-1a" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.private_subnet_1a_cidr
  availability_zone       = var.az_1a
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_tag}-private-subnet-1a"
  }
}

resource "aws_subnet" "private-subnet-1c" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.private_subnet_1c_cidr
  availability_zone       = var.az_1c
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_tag}-private-subnet-1c"
  }
}
