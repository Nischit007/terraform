variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

data "aws_availability_zones" "available" {
  state = "available"
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  name = "my-vpc"
  cidr = "10.0.0.0/16"

  azs = data.aws_availability_zones.available.names
  public_subnets  = ["10.0.1.0/24"]
  private_subnets = ["10.0.2.0/24"]
 
  tags = {
    Terraform   = "true"
    Environment = "dev"
  }


}