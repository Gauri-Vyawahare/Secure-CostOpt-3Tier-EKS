variable "private_subnets" {
  type = list(string)
}

variable "web_sg_id" {
  type = string
}

variable "iam_role_arn" {
  type = string
}

variable "target_group_arn" {
  type = string
}
