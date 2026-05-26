module "vpc" {

  source = "./modules/vpc"

  cidr_block = "192.168.0.0/16"
}

module "s3" {

  source = "./modules/s3-bucket"

  bucket_name = "sandy-s3-project-name"
  acl         = "private"
}

module "ec2" {

  source = "./modules/ec2-instance"

  instance_name   = "project"
  instance_ami    = "ami-0236922087fa98b6e"
  instance_type   = "t2.micro"
  key_name        = "DEVOPS"
  root_ebs_volume = 20

  subnet_id        = module.vpc.public_subnet_1_id
  security_group_id = module.vpc.security_group_id
}
