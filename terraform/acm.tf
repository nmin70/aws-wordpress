# ============================================================
# ACM certificate resources
# ============================================================
resource "aws_acm_certificate" "cert" {
  domain_name               = "*.${var.domain}"
  subject_alternative_names = [var.domain]
  validation_method         = "DNS"

  tags = {
    Name = "${var.domain}-${var.acm_name_tag}"
  }
}
