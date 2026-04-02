# Get Secret from AWS

data "aws_secretsmanager_secret_version" "db_secret" {
  secret_id = var.secret_arn
}

# Decode JSON
locals {
  db_credentials = jsondecode(data.aws_secretsmanager_secret_version.db_secret.secret_string)
}

resource "aws_db_subnet_group" "db_subnet_group" {
  name = "${var.project_name}-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "${var.project_name}-db-subnet-group"
  }
}

resource "aws_db_instance" "rds_instance" {
  identifier = "${var.project_name}-db"

  engine = "mysql"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  multi_az = false
  backup_retention_period = 0

  db_name = var.db_name
  username = local.db_credentials.username
  password = local.db_credentials.password

  db_subnet_group_name = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [ var.rds_sg_id ]

  publicly_accessible = false

  skip_final_snapshot = true


  tags = {
    Name = "${var.project_name}-rds"
  }
}