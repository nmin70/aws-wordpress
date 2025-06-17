# ------------------------------------------------------------
# Route53
# ------------------------------------------------------------
#-----------------------------------
# ACM証明書検証用DNSレコード
#-----------------------------------
resource "aws_route53_record" "cert_validation" {
  for_each = {
    for item in aws_acm_certificate.cert.domain_validation_options : item.domain_name => {
      name   = item.resource_record_name
      record = item.resource_record_value
      type   = item.resource_record_type
    }
  }

  allow_overwrite = true
  zone_id         = data.aws_route53_zone.route53_zone.zone_id
  name            = each.value.name
  type            = each.value.type
  records         = [each.value.record]
  ttl             = 60
}

#-----------------------------------
# ALBのAレコード
#-----------------------------------
resource "aws_route53_record" "route53_a_record" {
  zone_id = data.aws_route53_zone.route53_zone.zone_id
  name    = "your-domain.com"
  type    = "A"

  alias {
    name                   = aws_lb.alb.dns_name
    zone_id                = aws_lb.alb.zone_id
    evaluate_target_health = true
  }
}
