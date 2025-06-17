#-----------------------------------
# Route Table Association (Public)
#-----------------------------------
# public-rt-1a
resource "aws_route_table_association" "public-rt-1a" {
  subnet_id      = aws_subnet.public-subnet-1a.id
  route_table_id = aws_route_table.public-rt.id
}

# public-rt-1c
resource "aws_route_table_association" "public-rt-1c" {
  subnet_id      = aws_subnet.public-subnet-1c.id
  route_table_id = aws_route_table.public-rt.id
}

#-----------------------------------
# Route Table Association (Private)
#-----------------------------------
# private-rt-1a
resource "aws_route_table_association" "private-rt-1a" {
  subnet_id      = aws_subnet.private-subnet-1a.id
  route_table_id = aws_route_table.private-rt.id
}

# private-rt-1c
resource "aws_route_table_association" "private-rt-1c" {
  subnet_id      = aws_subnet.private-subnet-1c.id
  route_table_id = aws_route_table.private-rt.id
}