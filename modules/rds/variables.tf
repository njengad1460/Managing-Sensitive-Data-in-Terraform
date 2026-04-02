variable "project_name" {
  type = string
}

variable "private_subnet_ids" {
  description = "Private subnets for RDS"
  type        = list(string)
}

variable "rds_sg_id" {
  description = "RDS security group"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "secret_arn" {
  description = "Secrets Manager ARN"
  type        = string
}