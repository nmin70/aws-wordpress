# ============================================================
# Observability
# ============================================================
resource "aws_cloudwatch_log_group" "this" {
  for_each = var.cloudwatch_log_groups

  name              = each.value.name
  retention_in_days = each.value.retention

  tags = {
    Name = "${var.project_tag}-${each.key}-${each.value.tag_name}"
  }
}