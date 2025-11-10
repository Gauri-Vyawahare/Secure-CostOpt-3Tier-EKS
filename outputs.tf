output "alb_dns" {
  value = module.alb.alb_dns_name
}

output "rds_endpoint" {
  value = module.database.rds_cluster_endpoint
}

# REMOVE OR COMMENT OUT EKS ENDPOINT
# output "eks_endpoint" {
#   value = module.eks.cluster_endpoint
# }