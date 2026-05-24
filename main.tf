# 모듈 조합

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
        source  = "hashicorp/aws"
        version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ==================================================
# Network Module
# ==================================================
module "network" {
  source = "./modules/network"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_nat_gateway   = var.enable_nat_gateway
}


# ==================================================
# Security Module
# ==================================================
module "security" {
  source = "./modules/security"

  project_name = var.project_name
  vpc_id       = module.network.vpc_id
  app_port     = var.app_port
}


# ==================================================
# Load Balancer Module
# ==================================================
module "loadbalancer" {
  source = "./modules/loadbalancer"

  project_name               = var.project_name
  vpc_id                     = module.network.vpc_id
  public_subnet_ids          = module.network.public_subnet_ids
  alb_security_group_id      = module.security.alb_security_group_id
  target_port                = var.app_port
  enable_deletion_protection = var.enable_deletion_protection
}


# ==================================================
# Compute Module
# ==================================================
module "compute" {
  source = "./modules/compute"

  project_name          = var.project_name
  ami_id                = var.ami_id
  instance_type         = var.instance_type
  key_name              = var.key_name
  ec2_security_group_id = module.security.ec2_security_group_id
  private_subnet_ids    = module.network.private_subent_ids
  target_group_arn      = module.loadbalancer.target_group_arn

  min_size              = var.asg_min_size
  max_size              = var.asg_max_size
  desired_capacity      = var.asg_desired_capacity
  cpu_target_value      = var.asg_cpu_target_value

  # user_data             = var.user_data
}