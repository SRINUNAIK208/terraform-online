resource "aws_lb_target_group" "product" {
  name        = "${var.project}-${var.env}-product"
  target_type = "instance"
  port        = 3550
  protocol    = "HTTP"
  protocol_version = "GRPC"
  vpc_id      = local.vpc_id

  health_check {
    healthy_threshold = 3
    interval = 5 
    matcher = "0"
    path = "/grpc.health.v1.Health/Check"
    port = 3550
    protocol = "HTTP"
    timeout = 3
    unhealthy_threshold = 2

  }
}

resource "aws_instance" "product" {
  ami           = local.ami_id
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.product_sg_id]
  subnet_id = local.private_subnet_ids[0]
  

  tags =merge(
    local.common_tags,
    { 
        Name = "${var.project}-${var.env}-product"
    }
  )
}

resource "terraform_data" "bootstrap" {
  triggers_replace = [
    aws_instance.product.id
  ]
  connection {
    type        = "ssh"
    user        = "ec2-user" # Use "ubuntu" for Ubuntu AMIs
    password    = "DevOps321"
    host        =  aws_instance.product.private_ip
    timeout     = "5m"
  }

    provisioner "file" {
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

   provisioner "remote-exec" {
    inline = [
      "sudo chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh product" 
    ]
  }
  depends_on = [aws_instance.product]
}


resource "aws_ec2_instance_state" "product_stopped" {
  instance_id = aws_instance.product.id
  state       = "stopped"
  depends_on = [terraform_data.bootstrap]
  
}

resource "aws_ami_from_instance" "product" {
  name               = "${var.project}-${var.env}-product"
  source_instance_id = aws_instance.product.id
  depends_on = [aws_ec2_instance_state.product_stopped]
}

  
resource "terraform_data" "terminate_instance" {
  triggers_replace = [
    aws_instance.product.id
  ]

  provisioner "local-exec" {
    command = "aws ec2 terminate-instances --instance-ids ${aws_instance.product.id}"
  }
    depends_on = [aws_ami_from_instance.product]
}

resource "aws_launch_template" "product" {
  name = "${var.project}-${var.env}-product"
  image_id = aws_ami_from_instance.product.id
  instance_initiated_shutdown_behavior = "terminate"
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.product_sg_id]

  tag_specifications {
    resource_type = "instance"

    tags = merge (
        local.common_tags,
        {
            Name = "${var.project}-${var.env}"
        }
    )
  }

   tag_specifications {
    resource_type = "volume"

    tags =  merge (
        local.common_tags,
        {
            Name = "${var.project}-${var.env}"
        }
    )
  }
  
   tags =  merge (
        local.common_tags,
        {
            Name = "${var.project}-${var.env}"
        }
    )
     depends_on = [terraform_data.terminate_instance]
 
}

resource "aws_autoscaling_group" "product" {
  name                      = "${var.project}-${var.env}"
  max_size                  = 5
  min_size                  = 2
  health_check_grace_period = 300
  health_check_type         = "ELB"
  desired_capacity          = 2
  vpc_zone_identifier       =local.private_subnet_ids
  target_group_arns         = [aws_lb_target_group.product.arn]

 launch_template {
    id      = aws_launch_template.product.id
    version = aws_launch_template.product.latest_version
  }

  tag {
    key                 = "Name"
    value               = "${var.project}-${var.env}-product"
    propagate_at_launch = true
  }

  instance_refresh {
    strategy = "Rolling"
    preferences {
      min_healthy_percentage = 50
    }
    triggers = ["launch_template"]
  }
   timeouts {
    delete = "15m"
  }
  
}
  
resource "aws_autoscaling_policy" "product" {
  autoscaling_group_name = aws_autoscaling_group.product.name
  name                   = "${var.project}-${var.env}"
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 40.0
  }
  
}


resource "aws_lb_listener_rule" "main" {
  listener_arn = local.backend_alb_listener_arn
  priority     = 99

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.product.arn
  }

  condition {
    host_header {
      values = ["product.backend-dev.srinunaik.online"]
    }
  }
}


