# ------------------------------------------------------------
# ALB
# ------------------------------------------------------------
resource "aws_lb" "alb" {
  name               = "wordpress-alb"
  load_balancer_type = "application"

  internal           = false
  ip_address_type = "ipv4"
  subnets = [
    data.terraform_remote_state.vpc.outputs.subnets.public["wordpress-public-subnet-1a"].id,
    data.terraform_remote_state.vpc.outputs.subnets.public["wordpress-public-subnet-1c"].id
  ]
  security_groups    = [aws_security_group.elb.id]


  tags = {
    Name = "wordpress-alb"
  }
}

# ------------------------------------------------------------
# リスナー
# ------------------------------------------------------------
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.alb.arn
  protocol          = "HTTP"
  port              = 80

  default_action {
    type = "redirect"

    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.alb.arn
  protocol          = "HTTPS"
  port              = 443

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.alb-tg.arn
  }

  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  certificate_arn   = aws_acm_certificate.cert.arn

  
}

# ------------------------------------------------------------
# ターゲットグループ
# ------------------------------------------------------------
resource "aws_lb_target_group" "alb-tg" {
  name     = "wordpress-alb-tg"
  target_type      = "instance"
  protocol = "HTTP"
  port     = 80

  ip_address_type = "ipv4"
  protocol_version = "HTTP1"

  vpc_id = data.terraform_remote_state.vpc.outputs.vpc.id

  health_check {
    protocol            = "HTTP"
    path                = "/"
    port                = "traffic-port"
    healthy_threshold   = 5
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    matcher             = "200,301"
  }

  tags = {
    Name = "wordpress-alb-tg"
  }
}

resource "aws_alb_target_group_attachment" "alb-tg-attachment-1" {
  for_each = {
    "1" = aws_instance.ec2[0].id,
    "2" = aws_instance.ec2[1].id
  }
  target_group_arn = aws_lb_target_group.alb-tg.arn
  target_id        = each.value
  port             = 80
}



