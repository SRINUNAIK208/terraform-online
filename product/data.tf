data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.env}/vpc_id"
}

data "aws_ssm_parameter" "product_sg_id" {
  name = "/${var.project}/${var.env}/product_sg_id"
}
data "aws_ssm_parameter" "private_subnet_ids" {
  name = "/${var.project}/${var.env}/private_subnet_ids"
}
data "aws_ssm_parameter" "backend_alb_listener_arn" {
  name = "/${var.project}/${var.env}/backend_alb_listener_arn"
}