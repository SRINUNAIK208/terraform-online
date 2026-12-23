locals {
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    ami_id = data.aws_ami.joindevops.id
    product_sg_id=data.aws_ssm_parameter.product_sg_id.value
    private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
    common_tags = {
        project= var.project
        terraform = true
        env = var.env

    }
    backend_alb_listener_arn = data.aws_ssm_parameter.backend_alb_listener_arn.value
}