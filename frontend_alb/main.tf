resource "aws_lb" "frontend_alb" {
  name               = "${var.project}-${var.env}-frontend-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [local.frontend_alb_sg_id]
  subnets            = local.public_subnet_ids
  enable_deletion_protection = true

  

  tags = merge(
    local.common_tags,
    {
        Name = "${var.project}-${var.env}-frontend-alb"
    }
  )
}

resource "aws_lb_listener" "frontend_alb" {
  load_balancer_arn = aws_lb.frontend_alb.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = "arn:aws:acm:us-east-1:388343452532:certificate/be29b71d-4597-412f-8f84-8f8266ae6d81"
  

  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/html"
      message_body = "<h1>Hello, I am from frontend ALB using HTTPS</h1>"
      status_code  = "200"
    }
  }
}



resource "aws_route53_record" "frontend_alb" {
  zone_id = var.zone_id
  name    = "frontend-dev.${var.zone_name}"
  type    = "A"

  alias {
    name                   = aws_lb.frontend_alb.dns_name
    zone_id                = aws_lb.frontend_alb.zone_id
    evaluate_target_health = true
    
  }
  allow_overwrite = true
}
