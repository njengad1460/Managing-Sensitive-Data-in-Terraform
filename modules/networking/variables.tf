variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type = string
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type = string
}

variable "private_subnet_cidr" {
  description = "Private subnet CIDR"
  type = string
}

variable "availability_zone" {
  description = "AZ for subnets"
  type = string
}

variable "private_subnet_2_cidr" {
  description = "Private subnet 2 CIDR"
  type = string
}

variable "availability_zone_2" {
  description = "Second AZ for RDS subnets"
  type = string
}

variable "project_name" {
  description = "Project name for tagging"
  type = string
}