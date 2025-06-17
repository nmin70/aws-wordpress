# ------------------------------------------------------------
#  RDSインスタンス  
# ------------------------------------------------------------
locals {
  rds_secret = jsondecode(
    aws_secretsmanager_secret_version.rds_admin_password.secret_string
  )
}

resource "aws_db_instance" "rds" {
  engine         = "mysql"
  engine_version = "8.0"
  identifier     = "wordpress-rds"
  multi_az            = false
  
  username = local.rds_secret.username
  password = local.rds_secret.password
  db_name  = local.rds_secret.db_name
  
  instance_class = "db.t3.micro"
  allocated_storage = 20
  storage_type   = "gp2"

  db_subnet_group_name = aws_db_subnet_group.rds_subnet_group.name
  publicly_accessible = false
  vpc_security_group_ids = [aws_security_group.rds.id]

  skip_final_snapshot = true
  backup_retention_period = 7 
}

# ------------------------------------------------------------  
# サブネットグループ
# ------------------------------------------------------------
resource "aws_db_subnet_group" "rds_subnet_group" {
  name = "wordpress-rds-subnet-group"
  subnet_ids = [
    data.terraform_remote_state.vpc.outputs.subnets.private["wordpress-private-subnet-1a"].id,
    data.terraform_remote_state.vpc.outputs.subnets.private["wordpress-private-subnet-1c"].id
  ]
}



