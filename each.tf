provider "aws" {
    region = "us-east-1"
}

resource "aws_instance" "app" {
    for_each = local.services
    ami = each.value.ami
    instance_type = var.environment == "prod" ? "t3.small" : "t3.micro"
    tags = {
        Name = each.key
        Environment = var.environment
    }
 }