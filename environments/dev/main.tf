provider "aws" {
  region = var.aws_region
}

module "networking" {
  source = "../../modules/networking"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr   = var.private_subnet_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr
  availability_zone     = var.availability_zone
  availability_zone_2   = var.availability_zone_2
}

module "security" {
  source = "../../modules/security"

  project_name = var.project_name
  vpc_id       = module.networking.vpc_id
  my_ip        = var.my_ip
}


module "rds" {
  source = "../../modules/rds"

  project_name       = var.project_name
  private_subnet_ids = [
    module.networking.private_subnet_id,
    module.networking.private_subnet_2_id
  ]
  rds_sg_id          = module.security.rds_sg_id
  db_name           = var.db_name
  secret_arn        = var.secret_arn
}

module "ec2" {
  source = "../../modules/ec2"

  project_name     = var.project_name
  public_subnet_id = module.networking.public_subnet_id
  ec2_sg_id        = module.security.ec2_sg_id
  key_name         = var.key_name
}


# dependancy flow
# networking → security → ec2 → rds → secrets