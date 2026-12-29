variable "aws_region" {
  description = "AWS region for the development environment"
  type        = string
}

variable "project_name" {
  description = "Name of the project that used in resources"
  type        = string
}

variable "environment" {
  description = "Development environment"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the development vpc"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets in two az"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets in two az"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Whether to create a NAT gateway for private subnets to access internet"
  type        = bool
  default     = false
}

variable "deploy_esc" {
  description = "Whether to deploy the ECS Fargate service"
  type        = bool
  default     = false
}
