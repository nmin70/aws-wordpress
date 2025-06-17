resource "aws_acm_certificate" "cert" {
  domain_name               = "*.your-domain.com"  # TODO: Change this
  subject_alternative_names = ["your-domain.com"]  # TODO: Change this
  validation_method         = "DNS"

  tags = {
    Name = "wordpress-acm"  # TODO: Change this
  }
}

