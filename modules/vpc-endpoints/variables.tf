variable "name_prefix" {
  description = "Name prefix for VPC Endpoints"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "private_subnets_ids" {
  description = "private subnets ids for interface endpoints"
  type        = list(string)
}

variable "private_route_table_ids" {
  description = "private route table ids for S3 gateway endpoint"
  type        = list(string)
}

variable "ecs_security_group_id" {
  description = "security group ID used by ECS"
  type        = string
}
