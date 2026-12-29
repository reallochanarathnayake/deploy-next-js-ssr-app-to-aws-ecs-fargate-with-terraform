output "vpc_id" {
  description = "Development VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public Subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "private-app_subnet_ids" {
  description = "Private App Subnet IDs"
  value       = module.networking.private-app_subnet_ids
}

output "availability_zones" {
  description = "Availability Zones used"
  value       = module.networking.availability_zones
}

output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = module.networking.nat_gateway_id
}

output "alb_security_group_id" {
  description = "ALB security group ID"
  value       = module.security_groups.alb_security_group_id
}

output "ecs_security_group_id" {
  description = "ECS security group ID"
  value       = module.security_groups.ecs_security_group_id
}

output "private_route_table_id" {
  description = "Private app Route table ID"
  value       = module.networking.private_route_table_id
}

output "interface_endpoint_ids" {
  description = "Interface VPC Endpoint IDs"
  value       = module.vpc_endpoints.interface_endpoint_ids
}

output "s3_endpoint_id" {
  description = "S3 Gateway endpoint ID"
  value       = module.vpc_endpoints.s3_endpoint_id
}

output "ecs_execution_role_arn" {
  description = "ECS task execution role ARN"
  value       = module.iam.ecs_execution_role_arn
}

output "ecs_task_role_arn" {
  description = "ECS task role ARN"
  value       = module.iam.ecs_task_role_arn
}

output "repository_name" {
  description = "ECR repository name"
  value       = module.ecr.repository_name
}

output "repository_url" {
  description = "ECR repository URL"
  value       = module.ecr.repository_url
}

output "repository_arn" {
  description = "ECR repository ARN"
  value       = module.ecr.repository_arn
}

output "alb_dns_name" {
  description = "Application Load Balancer DNS name"
  value       = module.alb.alb_dns_name
}

output "target_group_arn" {
  description = "Target group ARN for ECS"
  value       = module.alb.target_group_arn
}

output "cluster_name" {
  description = "Name of the ECS cluster"
  value       = var.deploy_esc ? module.ecs[0].cluster_name : null
}

output "service_name" {
  description = "Name of the ECS service"
  value       = var.deploy_esc ? module.ecs[0].service_name : null
}

output "task_definition_arn" {
  description = "ARN of the task definition revision, including the revision number"
  value       = var.deploy_esc ? module.ecs[0].task_definition_arn : null
}
