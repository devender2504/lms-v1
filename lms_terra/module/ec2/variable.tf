#Variable
variable "ami" {
    description = "AMI Id"
    type = string
}

variable "instance_type" {
    description = "Instance Type"
    type = string
}

variable "subnet_id" {
    description = "public subnets"
    type = string
}

variable "key_name" {
    description = "Key Name"
    type = string
}

variable "vpc_security_group_ids" {
    description = "security Groups Id"
    type = list(string)
}

# variable "user_data" {
#     description = "User data file"
# }

variable "instance_name" {
    description = "Instance Name"
}