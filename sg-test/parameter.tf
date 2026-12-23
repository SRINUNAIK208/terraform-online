resource "aws_ssm_parameter" "backend_alb_sg_id" {
  name  = "/${var.project}/${var.env}/backend_alb_sg_id"
  type  = "String"
  value = module.backend_alb.sg_id
}
resource "aws_ssm_parameter" "frontend_alb_sg_id" {
  name  = "/${var.project}/${var.env}/frontend_alb_sg_id"
  type  = "String"
  value = module.frontend_alb.sg_id
}
resource "aws_ssm_parameter" "bastion_sg_id" {
  name  = "/${var.project}/${var.env}/bastion_sg_id"
  type  = "String"
  value = module.bastion.sg_id
}
resource "aws_ssm_parameter" "redis_sg_id" {
  name  = "/${var.project}/${var.env}/redis_sg_id"
  type  = "String"
  value = module.redis.sg_id
}
resource "aws_ssm_parameter" "product_sg_id" {
  name  = "/${var.project}/${var.env}/product_sg_id"
  type  = "String"
  value = module.product.sg_id
}