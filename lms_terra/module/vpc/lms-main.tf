#VPC
resource "aws_vpc" "lms_vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = "${var.vpc_name}-lms-vpc"
  }
}

#Public subnet
resource "aws_subnet" "public_subnet_lms" {
  vpc_id     = aws_vpc.lms_vpc.id
  cidr_block = var.public_subnet_cidr
  availability_zone = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.vpc_name}-lms-public"
  }
}

#Internet Gateway
resource "aws_internet_gateway" "lms-ig" {
  vpc_id = aws_vpc.lms_vpc.id

  tags = {
    Name = "${var.vpc_name}-lms-ig"
  }
}

#Route Table
resource "aws_route_table" "lms-rt" {
  vpc_id = aws_vpc.lms_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.lms-ig.id
  }
  tags = {
    Name = "${var.vpc_name}-lms-rt"
  }
}

#Route Table
resource "aws_route_table_association" "lms-rt-assoc" {
  subnet_id      = aws_subnet.public_subnet_lms.id
  route_table_id = aws_route_table.lms-rt.id
}

# Security Group
resource "aws_security_group" "lms-sg" {
  name        = "${var.vpc_name}-lms-sg"
  description = "Allow Web Traffic"
  vpc_id      = aws_vpc.lms_vpc.id

  tags = {
    Name = "${var.vpc_name}-lms-sg"
  }
}

# Security Group Assoc
resource "aws_vpc_security_group_ingress_rule" "lms-sg-assoc-ssh" {
  security_group_id = aws_security_group.lms-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "lms-sg-assoc-http" {
  security_group_id = aws_security_group.lms-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "lms-sg-assoc-outbond" {
  security_group_id = aws_security_group.lms-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 0
  ip_protocol       = "tcp"
  to_port           = 65535
}

