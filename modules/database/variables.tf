variable "private_subnets" {
  description = "List of private subnet IDs"
  type        = list(string)
}

variable "db_sg_id" {
  description = "Security Group ID for the database"
  type        = string
}

variable "db_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}
variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}