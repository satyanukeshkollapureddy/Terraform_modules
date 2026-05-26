resource "aws_instance" "instance" {

  ami           = var.instance_ami
  instance_type = var.instance_type
  key_name      = var.key_name

  root_block_device {
    volume_size = var.root_ebs_volume
  }

  tags = {
    Name = var.instance_name
  }
  subnet_id = var.subnet_id

vpc_security_group_ids = [
  var.security_group_id
]

}
