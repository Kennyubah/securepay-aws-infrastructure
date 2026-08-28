output "aws_region" {
  description = "AWS Region hosting the SecurePay PoC."
  value       = var.aws_region
}

output "vpc_id" {
  description = "ID of the SecurePay VPC."
  value       = aws_vpc.securepay_vpc.id
}

output "app_server_instance_id" {
  description = "ID of the SecurePay application server."
  value       = aws_instance.securepay_app_server.id
}

output "app_server_public_ip" {
  description = "Public IPv4 address of the SecurePay application server."
  value       = aws_instance.securepay_app_server.public_ip
}

output "application_url" {
  description = "Temporary HTTP endpoint for the SecurePay PoC."
  value       = "http://${aws_instance.securepay_app_server.public_dns}"
}

output "audit_bucket_name" {
  description = "S3 bucket receiving validated CloudTrail audit logs."
  value       = aws_s3_bucket.securepay_audit.bucket
}

output "cloudtrail_arn" {
  description = "ARN of the multi-region SecurePay CloudTrail trail."
  value       = aws_cloudtrail.securepay_audit.arn
}

output "alerts_topic_arn" {
  description = "SNS topic used for SecurePay operational alerts."
  value       = aws_sns_topic.securepay_alerts.arn
}
