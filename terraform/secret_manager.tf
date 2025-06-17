# ------------------------------------------------------------
# RDS admin password
# ------------------------------------------------------------  
resource "aws_secretsmanager_secret" "rds_admin_password" {
  name        = "rds-mysql-admin"
  description = "RDS mysql admin password"
  recovery_window_in_days = 0 #検証中のため、削除時に即座に削除されるよう設定
}

resource "aws_secretsmanager_secret_version" "rds_admin_password" {
  secret_id     = aws_secretsmanager_secret.rds_admin_password.id
  secret_string = jsonencode({
    username = "admin"
    password = "dummypassword"
    db_name  = "wordpress"
  })

  lifecycle {
    ignore_changes = [secret_string]
  }
}

