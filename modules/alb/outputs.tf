output "alb_arn" {
  description = "Application Load Balancer ARN"
  value       = aws_lb.this.arn
}

output "alb_dns_name" {
  description = "Application Load Balancer DNS name"
  value       = aws_lb.this.dns_name
}

output "alb_zone_id" {
  description = "Application Load Balancer Route 53 hosted zone ID"
  value       = aws_lb.this.zone_id
}

output "target_group_arn" {
  description = "Target group ARN for ECS"
  value       = aws_lb_target_group.this.arn
}

output "http_listner_arn" {
  description = "Http listner ARN"
  value       = aws_lb_listener.http.arn
}
