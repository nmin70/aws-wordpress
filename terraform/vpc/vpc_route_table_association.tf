# ============================================================
# Route table associations
# ============================================================
# Public associations
resource "aws_route_table_association" "public-rt-1a" {
  subnet_id      = aws_subnet.public-subnet-1a.id
  route_table_id = aws_route_table.public-rt.id
}

resource "aws_route_table_association" "public-rt-1c" {
  subnet_id      = aws_subnet.public-subnet-1c.id
  route_table_id = aws_route_table.public-rt.id
}

# Private associations
resource "aws_route_table_association" "private-rt-1a" {
  subnet_id      = aws_subnet.private-subnet-1a.id
  route_table_id = aws_route_table.private-rt.id
}

resource "aws_route_table_association" "private-rt-1c" {
  subnet_id      = aws_subnet.private-subnet-1c.id
  route_table_id = aws_route_table.private-rt.id
}