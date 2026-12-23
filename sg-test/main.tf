module "redis"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-redis"
    sg_description = "creating sg for redis"
}


module "product"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-product"
    sg_description = "creating sg for product"
}

module "cart"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-cart"
    sg_description = "creating sg for cart"
}

module "checkout"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-checkout"
    sg_description = "creating sg for checkout"
}

module "currency"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-currency"
    sg_description = "creating sg for currency"
}

module "email"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-email"
    sg_description = "creating sg for email"
}

module "payment"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-payment"
    sg_description = "creating sg for payment"
}

module "recommendation"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-recommendation"
    sg_description = "creating sg for recommendation"
}

module "shipping"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-shipping"
    sg_description = "creating sg for shipping"
}
module "frontend"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-frontend"
    sg_description = "creating sg for frontend"
}

module "backend_alb"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-backend_alb"
    sg_description = "creating sg for backend_alb"
}
module "bastion"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-bastion"
    sg_description = "creating sg for bastion"
}
module "frontend_alb"{
    source = "../security-group-module"
    sg_name = "${var.project}-${var.env}-frontend_alb"
    sg_description = "creating sg for frontend_alb"
}


resource "aws_security_group_rule" "cart_redis" {
  type              = "ingress"
  from_port         = 6379
  to_port           = 6379
  protocol          = "tcp"
  source_security_group_id = module.cart.sg_id
  security_group_id = module.redis.sg_id
}

resource "aws_security_group_rule" "bastion_redis" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.redis.sg_id
}

resource "aws_security_group_rule" "bastion_redis_6379" {
  type              = "ingress"
  from_port         = 6379
  to_port           = 6379
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.redis.sg_id
}

resource "aws_security_group_rule" "bastion_cart" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.cart.sg_id
}

resource "aws_security_group_rule" "bastion_checkout" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.checkout.sg_id
}

resource "aws_security_group_rule" "bastion_currency" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.currency.sg_id
}

resource "aws_security_group_rule" "bastion_email" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.email.sg_id
}

resource "aws_security_group_rule" "bastion_frontend" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.frontend.sg_id
}

resource "aws_security_group_rule" "bastion_payment" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.payment.sg_id
}

resource "aws_security_group_rule" "bastion_product" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.product.sg_id
}


resource "aws_security_group_rule" "bastion_recommendation" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.recommendation.sg_id
}

resource "aws_security_group_rule" "bastion_shipping" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.shipping.sg_id
}

resource "aws_security_group_rule" "backend_alb_cart" {
  type              = "ingress"
  from_port         = 7070
  to_port           = 7070
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.cart.sg_id
}

resource "aws_security_group_rule" "backend_alb_checkout" {
  type              = "ingress"
  from_port         = 5050
  to_port           = 5050
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.checkout.sg_id
}

resource "aws_security_group_rule" "backend_alb_currency" {
  type              = "ingress"
  from_port         = 7000
  to_port           = 7000
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.currency.sg_id
}

resource "aws_security_group_rule" "backend_alb_email" {
  type              = "ingress"
  from_port         = 8080
  to_port           = 8080
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.email.sg_id
}

resource "aws_security_group_rule" "backend_alb_payment" {
  type              = "ingress"
  from_port         = 50051
  to_port           = 50051
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.payment.sg_id
}

resource "aws_security_group_rule" "backend_alb_product" {
  type              = "ingress"
  from_port         = 3550
  to_port           = 3550
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.product.sg_id
}

resource "aws_security_group_rule" "backend_alb_recommendation" {
  type              = "ingress"
  from_port         = 8080
  to_port           = 8080
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.recommendation.sg_id
}

resource "aws_security_group_rule" "backend_alb_shipping" {
  type              = "ingress"
  from_port         = 50051
  to_port           = 50051
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.shipping.sg_id
}

resource "aws_security_group_rule" "shipping_backend_alb" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.shipping.sg_id
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "product_backend_alb" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.product.sg_id
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "cart_backend_alb" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.cart.sg_id
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "currency_backend_alb" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.currency.sg_id
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "emil_backend_alb" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.email.sg_id
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "payment_backend_alb" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.payment.sg_id
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "frontend_backend_alb" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.frontend.sg_id
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "frontend_alb_frontend" {
  type              = "ingress"
  from_port         = 8080
  to_port           = 8080
  protocol          = "tcp"
  source_security_group_id = module.frontend_alb.sg_id
  security_group_id = module.frontend.sg_id
}

resource "aws_security_group_rule" "frontend_alb_https_443" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = module.frontend_alb.sg_id
}

# additional
resource "aws_security_group_rule" "frontend_alb_http_80" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = module.frontend_alb.sg_id
}

resource "aws_security_group_rule" "laptop_bastion" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = module.bastion.sg_id
}