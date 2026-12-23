resource "aws_instance" "redis" {
  ami           = local.ami_id
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.redis_sg_id]
  subnet_id = local.private_subnet_ids[0]
  

  tags =merge(
    local.common_tags,
    { 
        Name = "${var.project}-${var.env}-redis"
    }
  )
}


resource "terraform_data" "bootstrap" {
  triggers_replace = [
    aws_instance.redis.id
  ]
  connection {
    type        = "ssh"
    user        = "ec2-user" # Use "ubuntu" for Ubuntu AMIs
    password    = "DevOps321"
    host        =  aws_instance.redis.private_ip
    timeout     = "5m"
  }

    provisioner "file" {
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

   provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh redis" 
    ]
  }
}

resource "aws_route53_record" "redis" {
  zone_id = var.zone_id
  name    = "redis-${var.env}.${var.zone_name}"
  type    = "A"
  ttl     = 300
  records = [aws_instance.redis.private_ip]
  allow_overwrite = true
}