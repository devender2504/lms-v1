#Output
output "lms_instance_id" {
    value = aws_instance.lms_ec2.id
}

output "lms_public_ip" {
    value = aws_instance.lms_ec2.public_ip
}
