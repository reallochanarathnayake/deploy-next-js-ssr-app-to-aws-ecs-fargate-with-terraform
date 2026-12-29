variable "name_prefix" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the vpc"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets in two az"
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_cidrs) >= 2
    error_message = "Atleast two public subnet CIDRs ar required"
  }
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets in two az"
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_cidrs) >= 2
    error_message = "Atleast two private subnet CIDRs ar required"
  }
}

variable "enable_nat_gateway" {
  description = "Whether to create a NAT gateway for private subnets to access internet"
  type        = bool
  default     = false
}

variable "availability_zones" {
  description = "Availability zones for the subnets"
  type        = list(string)
}
