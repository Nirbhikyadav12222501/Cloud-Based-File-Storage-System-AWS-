output "api_endpoint" {
  description = "API Gateway endpoint"
  value       = aws_apigatewayv2_api.http_api.api_endpoint
}

output "s3_bucket" {
  description = "S3 bucket name used to store files"
  value       = aws_s3_bucket.files.bucket
}

output "rds_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.postgres.endpoint
}

output "alb_dns" {
  description = "ALB DNS name"
  value       = aws_lb.alb.dns_name
}
