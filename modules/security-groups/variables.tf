variable "name_prefix" {
  description = "Name prefix for security groups"
  type        = string
}

variable "vpc_id" {
  description = "ID of the vpc where security groups need to be created"
  type        = string
}
