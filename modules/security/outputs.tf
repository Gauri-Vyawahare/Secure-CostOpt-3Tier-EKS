output "alb_sg_id" {
  description = "Security Group ID for ALB"
  value       = aws_security_group.alb.id
}

output "web_sg_id" {
  description = "Security Group ID for Web tier"
  value       = aws_security_group.web.id
}

output "app_sg_id" {
  description = "Security Group ID for App tier"
  value       = aws_security_group.app.id
}

output "db_sg_id" {
  description = "Security Group ID for Database"
  value       = aws_security_group.db.id
}

output "eks_sg_id" {
  description = "Security Group ID for EKS cluster"
  value       = aws_security_group.eks.id
}