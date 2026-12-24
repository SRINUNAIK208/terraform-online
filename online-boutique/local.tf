locals {
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    ami_id = data.aws_ami.joindevops.id
    sg_id=data.aws_ssm_parameter.sg_id.value
    private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
    common_tags = {
        project= var.project
        terraform = true
        env = var.env

    }
   
  backend_alb_listener_arn = data.aws_ssm_parameter.backend_alb_listener_arn.value
  frontend_alb_listener_arn = data.aws_ssm_parameter.frontend_alb_listener_arn.value

  listener_arn = var.name == "frontend" ? local.frontend_alb_listener_arn : local.backend_alb_listener_arn
 port = {
        frontend = 8080
        product  = 3550
        cart     = 7070
        currency = 7000
        checkout = 5050
        recommendation = 8080
        shipping = 50051
        payment =  50051
        email = 8080
    }
   protocol_version = var.name == "frontend" ? "HTTP1" : "GRPC"
   path             = var.name == "frontend" ? "/" : "/grpc.health.v1.Health/Check"
   matcher          = var.name == "frontend" ? "200" : "0"
   rule   = var.name == "frontend" ? "${var.name}-${var.env}.${var.zone_name}" : "${var.name}.backend-${var.env}.${var.zone_name}"
}