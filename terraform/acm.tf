# ------------------------------------------------------------
# ACM証明書の作成 (nmin.jp)
# ------------------------------------------------------------
resource "aws_acm_certificate" "cert" {
  domain_name               = "*.nmin.jp"
  subject_alternative_names = ["nmin.jp"]
  validation_method         = "DNS"

  tags = {
    Name = "nmin-jp-acm"
  }
}

