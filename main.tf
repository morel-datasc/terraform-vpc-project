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

resource "aws_instance" "create_instance" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.create_pub_subnet.id
  security_groups = [aws_security_group.create_sg.id]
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