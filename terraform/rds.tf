# ============================================================
# RDS resources
# ============================================================
# Credentials
locals {
  rds_secret = jsondecode(
    aws_secretsmanager_secret_version.rds_admin_password.secret_string
  )
}

# DB instance
resource "aws_db_instance" "rds" {
  engine         = var.rds_engine
  engine_version = var.rds_engine_version
  identifier     = "${var.project_tag}-rds"
  multi_az       = false

  username = local.rds_secret.username
  password = local.rds_secret.password
  db_name  = local.rds_secret.db_name

  instance_class    = var.rds_instance_class
  allocated_storage = var.rds_allocated_storage
  storage_type      = var.rds_storage_tupe

  db_subnet_group_name   = aws_db_subnet_group.rds_subnet_group.name
  publicly_accessible    = false
  vpc_security_group_ids = [aws_security_group.rds.id]

  skip_final_snapshot     = true
  backup_retention_period = var.rds_snapshot_retention_period
}


# Subnet group
resource "aws_db_subnet_group" "rds_subnet_group" {
  name = "${var.project_tag}-rds-subnet-group"
  subnet_ids = [
    data.terraform_remote_state.vpc.outputs.subnets.private["${var.project_tag}-private-subnet-1a"].id,
    data.terraform_remote_state.vpc.outputs.subnets.private["${var.project_tag}-private-subnet-1c"].id
  ]
}



