#Variable
variable "vpc_cidr" {
  description = "Vpc CIDR Block "
  type = string
}

variable "vpc_name" {
  description = "VPC name"
  type = string
}

variable "public_subnet_cidr" {
    description = "CIDR Block for the Public Subnet"
    type = string
}

variable "availability_zone" {
    description = "Avaliblity Zone for Public Subnet"
    type = string
}
