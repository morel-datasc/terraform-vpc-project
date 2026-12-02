resource "aws_vpc" "create_vpc" {
  cidr_block = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = "${var.naming_prefix}-vpc"
  }
}

resource "aws_subnet" "create_prv_subnet" {
    vpc_id = aws_vpc.create_vpc.id
    cidr_block = var.prv_subnet_cidr

    tags = {
        Name = "${var.naming_prefix}-private-subnet"
    }
}

resource "aws_subnet" "create_pub_subnet" {
    vpc_id = aws_vpc.create_vpc.id
    cidr_block = var.pub_subnet_cidr

    tags = {
        Name = "${var.naming_prefix}-public-subnet"
    }
}

resource "aws_internet_gateway" "create_igw" {
    vpc_id = aws_vpc.create_vpc.id

    tags = {
        Name = "${var.naming_prefix}-igw"
    }
}

resource "aws_route_table" "create_route_table" {
    vpc_id = aws_vpc.create_vpc.id

    route {
        cidr_block = var.vpc_cidr
        gateway_id = "local"
    }
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.create_igw.id
    }

    tags = {
        Name = "${var.naming_prefix}-route-table"
    }
}

resource "aws_route_table_association" "associate_route_table" {
    subnet_id = aws_subnet.create_pub_subnet.id
    route_table_id = aws_route_table.create_route_table.id
}