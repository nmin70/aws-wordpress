# ------------------------------------------------------------
# ACM証明書の作成 (nmin.jp)
# ------------------------------------------------------------
resource "aws_acm_certificate" "cert" {
  domain_name               = "*.your-domain.com"
  subject_alternative_names = ["your-domain.com"]
  validation_method         = "DNS"

  tags = {
    Name = "your-domain-acm"
  }
}

