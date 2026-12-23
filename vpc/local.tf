locals {
    common_tags = {
        project= var.project
        terraform = true
        env = var.env

    }
    availability_zone   = slice(data.aws_availability_zones.available.names, 0, 2)

}