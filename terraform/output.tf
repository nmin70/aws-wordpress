# ============================================================
# Outputs
# ============================================================
# EC2
output "ec2_instance_ids" {
  value = aws_instance.ec2[*].id
}

# RDS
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
  value       = lookup(local.rds_secret, "username", null)
  sensitive   = true
}

output "rds_password" {
  description = "RDS admin password"
  value       = lookup(local.rds_secret, "password", null)
  sensitive   = true
}

output "rds_database" {
  description = "RDS database name"
  value       = lookup(local.rds_secret, "db_name", null)
  sensitive   = true
}

# Ansible inventory
resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventories/inventories.yml"

  content = yamlencode({
    wordpress = {
      hosts = {
        for index, instance in aws_instance.ec2 :
        "wordpress-${index + 1}" => {
          ansible_host = instance.id
        }
      }

      vars = {
        wordpress_domain            = var.domain
        web_root                    = "/var/www/${var.domain}"
        aws_region                  = var.aws_region
        ansible_connection          = "amazon.aws.aws_ssm"
        ansible_user                = var.ec2_user
        ansible_aws_ssm_region      = var.aws_region
        ansible_aws_ssm_bucket_name = aws_s3_bucket.ansible_ssm.bucket
        s3_media_bucket             = aws_s3_bucket.media.bucket
        rds_db_endpoint             = trimsuffix(aws_db_instance.rds.endpoint, format(":%d", aws_db_instance.rds.port))
        rds_db_port                 = aws_db_instance.rds.port
        rds_db_user                 = lookup(local.rds_secret, "username", null)
        rds_wp_database             = lookup(local.rds_secret, "db_name", null)
        rds_wp_user                 = var.wp_user
      }
    }
  })
}

resource "local_file" "ansible_secret" {
  filename = "${path.module}/../ansible/vars/secret.yml"

  content = yamlencode({
    rds_db_password = var.rds_admin_password
    rds_wp_password = var.rds_wp_password
  })
}