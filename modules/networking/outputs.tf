output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "All IDs of the public subnets"
  value       = aws_subnet.public[*].id
}

output "private-app_subnet_ids" {
  description = "All IDs of the private app subnets"
  value       = aws_subnet.private_app[*].id
}

output "availability_zones" {
  description = "Availability Zones used by resources"
  value       = var.availability_zones
}

output "private_route_table_id" {
  description = "Route table associated with private application subnets"
  value       = aws_route_table.private.id
}

output "nat_gateway_id" {
  description = "NAT gateway ID, if enabled"
  value       = try(aws_nat_gateway.this[0].id, null)
}
