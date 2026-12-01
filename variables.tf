variable "region" {
    type = string
    default = "ca-central-1"
    description = "The AWS region to deploy resources in. Default value is ca-central-1."
    validation {
        condition = contains(["ap-northeast-1",
                              "ap-northeast-2",
                              "ap-northeast-3",
                              "ap-south-1",
                              "ap-southeast-1",
                              "ap-southeast-2",
                              "ca-central-1",
                              "eu-central-1",
                              "eu-north-1",
                              "eu-west-1",
                              "eu-west-2",
                              "eu-west-3",
                              "sa-east-1",
                              "us-east-1",
                              "us-east-2",
                              "us-west-1",
                              "us-west-2",
                              ], var.region)
        error_message = "The region must be a supported AWS region."
    }
}

variable "ami_id" {
    type = string
    default = "resolve:ssm:/aws/service/canonical/ubuntu/server/jammy/stable/current/amd64/hvm/ebs-gp2/ami-id"
    description = "The AMI ID to use for the EC2 instance. Default value is the latest Ubuntu 22.04 LTS AMI."
}

variable "instance_type" {
    type = string
    default = "t2.micro"
    description = "The type of EC2 instance to create. Default value is t2.micro."
}

variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
    description = "The CIDR block for the VPC. Default value is 10.0.0.0/16."
}

variable "pub_subnet_cidr" {
    type = string
    default = "10.0.1.0/24"
    description = "The CIDR block for the public subnet. Default value is 10.0.1.0/24."
}

variable "prv_subnet_cidr" {
    type = string
    default = "10.0.101.0/24"
    description = "The CIDR block for the private subnet. Default value is 10.0.101.0/24."
}

variable "ssh_ip" {
    type = string
    description = "The IP address allowed to SSH into the EC2 instance."
}

variable "naming_prefix" {
    type = string
    description = "The naming prefix to use for resources."
}