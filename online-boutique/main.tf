resource "aws_lb_target_group" "main" {
  name        = "${var.project}-${var.env}-${var.name}"
  target_type = "instance"
  port        = local.port[var.name]
  protocol    = "HTTP"
  protocol_version = local.protocol_version
  vpc_id      = local.vpc_id

  health_check {
    healthy_threshold = 3
    interval = 5 
    matcher = local.matcher
    path = local.path
    port = "traffic-port"
    protocol = "HTTP"
    timeout = 3
    unhealthy_threshold = 2

  }
}

resource "aws_instance" "main" {
  ami           = local.ami_id
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.sg_id]
  subnet_id = local.private_subnet_ids[0]
  

  tags =merge(
    local.common_tags,
    { 
        Name = "${var.project}-${var.env}-${var.name}"
    }
  )
}

resource "terraform_data" "bootstrap" {
  triggers_replace = [
    aws_instance.main.id
  ]
  connection {
    type        = "ssh"
    user        = "ec2-user" # Use "ubuntu" for Ubuntu AMIs
    password    = "DevOps321"
    host        =  aws_instance.main.private_ip
    timeout     = "5m"
  }

    provisioner "file" {
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

   provisioner "remote-exec" {
    inline = [
      "sudo chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh ${var.name}" 
    ]
  }
  depends_on = [aws_instance.main]
}


resource "aws_ec2_instance_state" "main_stopped" {
  instance_id = aws_instance.main.id
  state       = "stopped"
  depends_on = [terraform_data.bootstrap]
  
}

resource "aws_ami_from_instance" "main" {
  name               = "${var.project}-${var.env}-${var.name}"
  source_instance_id = aws_instance.main.id
  depends_on = [aws_ec2_instance_state.main_stopped]
}

  
resource "terraform_data" "terminate_instance" {
  triggers_replace = [
    aws_instance.main.id
  ]

  provisioner "local-exec" {
    command = "aws ec2 terminate-instances --instance-ids ${aws_instance.main.id}"
  }
    depends_on = [aws_ami_from_instance.main]
}

resource "aws_launch_template" "main" {
  name = "${var.project}-${var.env}-${var.name}"
  image_id = aws_ami_from_instance.main.id
  instance_initiated_shutdown_behavior = "terminate"
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.sg_id]

  tag_specifications {
    resource_type = "instance"

    tags = merge (
        local.common_tags,
        {
            Name = "${var.project}-${var.env}-${var.name}"
        }
    )
  }

   tag_specifications {
    resource_type = "volume"

    tags =  merge (
        local.common_tags,
        {
            Name = "${var.project}-${var.env}-${var.name}"
        }
    )
  }
  
   tags =  merge (
        local.common_tags,
        {
            Name = "${var.project}-${var.env}-${var.name}"
        }
    )
     depends_on = [terraform_data.terminate_instance]
 
}

resource "aws_autoscaling_group" "main" {
  name                      = "${var.project}-${var.env}-${var.name}"
  max_size                  = 5
  min_size                  = 2
  health_check_grace_period = 300
  health_check_type         = "ELB"
  desired_capacity          = 2
  vpc_zone_identifier       =local.private_subnet_ids
  target_group_arns         = [aws_lb_target_group.main.arn]

 launch_template {
    id      = aws_launch_template.main.id
    version = aws_launch_template.main.latest_version
  }

  tag {
    key                 = "Name"
    value               = "${var.project}-${var.env}-${var.name}"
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
  
resource "aws_autoscaling_policy" "main" {
  autoscaling_group_name = aws_autoscaling_group.main.name
  name                   = "${var.project}-${var.env}-${var.name}"
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 40.0
  }
  
}


resource "aws_lb_listener_rule" "main" {
  listener_arn = local.listener_arn
  priority     = var.priority

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.main.arn
  }

  condition {
    host_header {
      values = [local.rule]
    }
  }
}


