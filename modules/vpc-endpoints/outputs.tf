output "interface_endpoint_ids" {
  description = "IDs of the interface VPC endpoints"
  value = {
    for service, endpoint in aws_vpc_endpoint.interface : service => endpoint.id
  }
}

output "s3_endpoint_id" {
  description = "S3 Gateway endpoint ID"
  value       = aws_vpc_endpoint.s3.id
}

output "endpoint_security_group_id" {
  description = "security group attached to interface endpoints"
  value       = aws_security_group.endpoints.id
}
