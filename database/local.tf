locals{
    ami_id = data.aws_ami.joindevops.id
    redis_sg_id = data.aws_ssm_parameter.redis_sg_id.value
    private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
    common_tags = {
        project= var.project
        terraform = true
        env = var.env

    }
}