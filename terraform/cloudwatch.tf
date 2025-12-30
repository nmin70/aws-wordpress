resource "aws_cloudwatch_log_group" "nginx_access" {
  name              = "/aws/ec2/nginx/access"
  retention_in_days = 7

  tags = {
    Name = "nginx-access-logs"
  }
}


resource "aws_cloudwatch_log_group" "nginx_error" {
  name              = "/aws/ec2/nginx/error"
  retention_in_days = 7

  tags = {
    Name = "nginx-error-logs"
  }
}


resource "aws_cloudwatch_log_group" "php_fpm_error" {
  name              = "/aws/ec2/php-fpm/error"
  retention_in_days = 7

  tags = {
    Name = "php-fpm-error-logs"
  }
}


resource "aws_cloudwatch_log_group" "sshd" {
  name              = "/aws/ec2/sshd"
  retention_in_days = 30

  tags = {
    Name = "sshd-logs"
  }
}