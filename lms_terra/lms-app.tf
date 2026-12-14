#Vpc Module
module "vpc" {
  source = "./module/vpc"
  vpc_cidr = "10.0.0.0/16"
  vpc_name = "lms-web"
  public_subnet_cidr = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
}

#Module
module "ec2" {
    source = "./module/ec2"
    ami = "ami-03db9d0d2480429f1"
    instance_type = "m7i-flex.large"
    subnet_id = module.vpc.public_subnet_id
    vpc_security_group_ids = [module.vpc.public_sg_id]
    key_name = "test"
    instance_name = "lms-web-ec2"
}
