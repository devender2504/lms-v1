#Output
output "vpc_id" {
    value = aws_vpc.lms_vpc.id
}

output "public_subnet_id" {
    value = aws_subnet.public_subnet_lms.id
}

output "public_sg_id" {
    value = aws_security_group.lms-sg.id
}