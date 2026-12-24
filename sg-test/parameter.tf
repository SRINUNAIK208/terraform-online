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
resource "aws_ssm_parameter" "cart_sg_id" {
  name  = "/${var.project}/${var.env}/cart_sg_id"
  type  = "String"
  value = module.cart.sg_id
}

resource "aws_ssm_parameter" "currency_sg_id" {
  name  = "/${var.project}/${var.env}/currency_sg_id"
  type  = "String"
  value = module.currency.sg_id
}
resource "aws_ssm_parameter" "checkout_sg_id" {
  name  = "/${var.project}/${var.env}/checkout_sg_id"
  type  = "String"
  value = module.checkout.sg_id
}
resource "aws_ssm_parameter" "email_sg_id" {
  name  = "/${var.project}/${var.env}/email_sg_id"
  type  = "String"
  value = module.email.sg_id
}
resource "aws_ssm_parameter" "recommendation_sg_id" {
  name  = "/${var.project}/${var.env}/recommendation_sg_id"
  type  = "String"
  value = module.recommendation.sg_id
}
resource "aws_ssm_parameter" "payment_sg_id" {
  name  = "/${var.project}/${var.env}/payment_sg_id"
  type  = "String"
  value = module.payment.sg_id
}
resource "aws_ssm_parameter" "shipping_sg_id" {
  name  = "/${var.project}/${var.env}/shiiping_sg_id"
  type  = "String"
  value = module.shipping.sg_id
}