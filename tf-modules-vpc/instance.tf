module "ec2-instance" {
  source = "terraform-aws-modules/ec2-instance/aws"
  version = "4.0.0"

    name = "my-ec2-instance"
    ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 AMI
    instance_type = "t3.micro"

    vpc_security_group_ids = [module.vpc.default_security_group_id]
    subnet_id              = module.vpc.public_subnets[0]

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}