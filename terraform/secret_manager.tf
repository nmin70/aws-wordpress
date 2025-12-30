resource "aws_secretsmanager_secret" "rds_admin_password" {
  name        = "rds-mysql-admin"
  description = "RDS mysql admin password"
  recovery_window_in_days = 0 
}

resource "aws_secretsmanager_secret_version" "rds_admin_password" {
  secret_id     = aws_secretsmanager_secret.rds_admin_password.id
  secret_string = jsonencode({
    username = var.rds_admin_username
    password = var.rds_admin_password
    db_name  = var.rds_admin_db_name
  })

  lifecycle {
    ignore_changes = [secret_string]
  }
}

