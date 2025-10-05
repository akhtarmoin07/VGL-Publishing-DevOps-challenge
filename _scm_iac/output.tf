output "alb_dns_name" {
  description = "The DNS name of the Application Load Balancer."
  value       = aws_lb.main.dns_name
}

output "db_endpoint" {
  description = "The internal endpoint of the RDS instance (used by containers)."
  value       = aws_db_instance.mysql.address
}