terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = ">= 6.60.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "networking" {
  source = "./networking"
  region = var.region
  ssh_ip = "73.109.157.191/32"
  naming_prefix = var.naming_prefix
}

resource "aws_instance" "create_instance" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = module.networking.public_subnet_id
  security_groups = [module.networking.sg_id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install nginx -y
              sudo systemctl start nginx
              sudo systemctl enable nginx
              EOF

  tags = {
    Name = "${var.naming_prefix}-nginx-instance"
  }
}