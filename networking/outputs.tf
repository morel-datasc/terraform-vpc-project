output "vpc_id" {
    value = aws_vpc.create_vpc.id
    description = "The ID of the VPC."
}

output "public_subnet_id" {
    value = aws_subnet.create_pub_subnet.id
    description = "The ID of the public subnet."
    depends_on = [aws_vpc.create_vpc]
}

output "private_subnet_id" {
    value = aws_subnet.create_prv_subnet.id
    description = "The ID of the private subnet."
    depends_on = [aws_vpc.create_vpc]
}

output "sg_id" {
    value = aws_security_group.create_sg.id
    description = "The ID of the security group."
    depends_on = [aws_vpc.create_vpc]
}