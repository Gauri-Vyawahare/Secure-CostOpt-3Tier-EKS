terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# === VPC MODULE ===
module "vpc" {
  source        = "./modules/vpc"
  vpc_cidr      = var.vpc_cidr
  public_cidrs  = var.public_cidrs
  private_cidrs = var.private_cidrs
  azs           = var.azs
}

# === SECURITY GROUPS ===
module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

# === IAM + SECRETS ===
module "iam" {
  source = "./modules/iam"
}

# === DATABASE (Aurora) ===
module "database" {
  source          = "./modules/database"
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets
  db_sg_id        = module.security.db_sg_id
  db_password     = module.iam.db_password
}

# === ALB + WAF ===
module "alb" {
  source         = "./modules/alb"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  alb_sg_id      = module.security.alb_sg_id
}


# === EKS CLUSTER ===
module "eks" {
  source          = "./modules/eks"
  cluster_name    = "3tier-eks"
  private_subnets = module.vpc.private_subnets
  vpc_id          = module.vpc.vpc_id
  eks_sg_id       = module.security.eks_sg_id
}