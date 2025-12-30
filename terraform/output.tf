output "ec2_instance_ids" {
  value = aws_instance.ec2[*].id
}

output "rds_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.rds.endpoint
}

output "rds_port" {
  description = "RDS port"
  value       = aws_db_instance.rds.port
}

output "rds_username" {
  description = "RDS admin username"
  value       = local.rds_secret.username
  sensitive   = true
}

output "rds_password" {
  description = "RDS admin password"
  value       = local.rds_secret.password
  sensitive   = true
}

output "rds_database" {
  description = "RDS database name"
  value       = local.rds_secret.db_name
  sensitive   = true
}
