# ============================================================
# Security groups and rules
# ============================================================
# ELB security group
resource "aws_security_group" "elb" {
  name        = "elb-sg"
  description = "ELB security group"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc.id

  tags = {
    Name = "${var.project_tag}-elb-sg"
  }
}

# ELB ingress rules
resource "aws_vpc_security_group_ingress_rule" "elb_ingress_http" {
  security_group_id = aws_security_group.elb.id
  description       = "HTTP from internet"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
  tags = {
    Name = "${var.project_tag}-elb-ingress-http"
  }
}

resource "aws_vpc_security_group_ingress_rule" "elb_ingress_https" {
  security_group_id = aws_security_group.elb.id
  description       = "HTTPS from internet"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
  tags = {
    Name = "${var.project_tag}-elb-ingress-https"
  }
}

# ELB egress rules
resource "aws_vpc_security_group_egress_rule" "elb_egress_http_to_app" {
  security_group_id            = aws_security_group.elb.id
  description                  = "HTTP to app"
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.app.id
  tags = {
    Name = "${var.project_tag}-elb-egress-app-sg"
  }
}


# App security group
resource "aws_security_group" "app" {
  name        = "app-sg"
  description = "App security group"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc.id

  tags = {
    Name = "${var.project_tag}-app-sg"
  }
}

# App ingress rules
resource "aws_vpc_security_group_ingress_rule" "app_ingress_http" {
  security_group_id            = aws_security_group.app.id
  description                  = "HTTP from ELB"
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.elb.id
  tags = {
    Name = "${var.project_tag}-app-ingress-http"
  }
}

# App egress rules
resource "aws_vpc_security_group_egress_rule" "app_egress_allow_all" {
  security_group_id = aws_security_group.app.id
  description       = "Allow all outbound"
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
  tags = {
    Name = "${var.project_tag}-app-egress-allow-all"
  }
}

# RDS security group
resource "aws_security_group" "rds" {
  name        = "rds-sg"
  description = "RDS security group"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc.id

  tags = {
    Name = "${var.project_tag}-rds-sg"
  }
}

# RDS ingress rules
resource "aws_vpc_security_group_ingress_rule" "rds_ingress" {
  security_group_id            = aws_security_group.rds.id
  description                  = "RDS from app"
  from_port                    = 3306
  to_port                      = 3306
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.app.id
  tags = {
    Name = "${var.project_tag}-rds-ingress-app-sg"
  }
}

# RDS egress rules
resource "aws_vpc_security_group_egress_rule" "rds_egress_allow_all" {
  security_group_id = aws_security_group.rds.id
  description       = "Allow all outbound"
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
  tags = {
    Name = "${var.project_tag}-rds-egress-allow-all"
  }
}

