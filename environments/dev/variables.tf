variable "project_name" {
  type = string
}

variable "aws_region" {
  type = string
}

# Networking
variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidr" {
  type = string
}

variable "private_subnet_cidr" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "private_subnet_2_cidr" {
  type = string
}

variable "availability_zone_2" {
  type = string
}
# Security
variable "my_ip" {
  description = "My IP for SSH"
  type        = string
}

# EC2
variable "key_name" {
  description = "Existing EC2 key pair"
  type        = string
}

# RDS
variable "db_name" {
  type = string
}



variable "secret_arn" {
  description = "ARN of the Secrets Manager secret for RDS"
  type        = string
}