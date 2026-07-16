variable "ubuntu_ami_id" {
    default = "ami-091138d0f0d41ff90"
}

variable "aws_ami_id" {
    default = "ami-0152204c1a187337c"
}

locals {
  services = {
    web = {
      instance_type = "t3.micro"
      ami = var.aws_ami_id
    }
    mobile = {
      instance_type = "t3.small"
      ami = var.ubuntu_ami_id
    }
  }
}

variable "environment" {
    default = "prod"
}