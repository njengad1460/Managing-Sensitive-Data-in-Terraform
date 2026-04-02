output "rds_endpoint" {
  value     = aws_db_instance.rds_instance.endpoint
  sensitive = true
}

output "rds_id" {
  value = aws_db_instance.rds_instance.id
}