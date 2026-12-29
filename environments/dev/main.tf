# VPC
# Subnets
# Internet Gateway
# Route Tables
# NAT Gateways
module "networking" {
  source = "../../modules/networking"

  name_prefix = local.name_prefix

  availability_zones = local.availability_zones

  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs

  enable_nat_gateway = var.enable_nat_gateway
}

# Security Groups and rules for For,
# Application Load Balancer
# ECS
module "security_groups" {
  source = "../../modules/security-groups"

  name_prefix = local.name_prefix
  vpc_id      = module.networking.vpc_id
}

module "vpc_endpoints" {
  source = "../../modules/vpc-endpoints"

  name_prefix             = local.name_prefix
  vpc_id                  = module.networking.vpc_id
  ecs_security_group_id   = module.security_groups.ecs_security_group_id
  private_route_table_ids = [module.networking.private_route_table_id]
  private_subnets_ids     = module.networking.private-app_subnet_ids
}

module "iam" {
  source = "../../modules/iam"

  name_prefix = local.name_prefix
}

module "ecr" {
  source = "../../modules/ecr"

  repository_name = local.name_prefix
  max_image_count = 30
}

module "alb" {
  source = "../../modules/alb"

  name_prefix           = "${local.name_prefix}-alb"
  vpc_id                = module.networking.vpc_id
  public_subnet_ids     = module.networking.public_subnet_ids
  alb_security_group_id = module.security_groups.alb_security_group_id
  health_check_path     = "/api/health"
}

module "ecs" {
  source = "../../modules/ecs"
  count  = var.deploy_esc ? 1 : 0

  name_prefix = local.name_prefix
  aws_region  = var.aws_region

  # Initial image in the ECR
  image_uri = "${module.ecr.repository_url}:initial"

  # Networking
  private_subnet_ids    = module.networking.private-app_subnet_ids
  ecs_security_group_id = module.security_groups.ecs_security_group_id

  # Load balancer
  target_group_arn = module.alb.target_group_arn

  # IAM
  execution_role_arn = module.iam.ecs_execution_role_arn
  task_role_arn      = module.iam.ecs_task_role_arn

  # Dev Configurations
  desired_count = 1
  cpu           = 256
  memory        = 512
}
