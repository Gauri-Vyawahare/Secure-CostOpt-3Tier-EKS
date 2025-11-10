output "role_arn" {
  description = "IAM Role ARN for EC2 & EKS"
  value       = aws_iam_role.app_role.arn
}

output "db_password" {
  description = "Generated DB master password"
  value       = random_password.db_password.result
  sensitive   = true
}