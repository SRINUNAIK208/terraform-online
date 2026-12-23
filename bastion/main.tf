resource "aws_instance" "bastion" {
  ami           = local.ami_id
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.bastion_sg_id]
  subnet_id = local.public_subnet_ids[0]
  user_data = file("bastion.sh")

  tags =merge(
    local.common_tags,
    { 
        Name = "${var.project}-${var.env}-bastion"
    }
  )
}