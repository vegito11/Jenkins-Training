module "vpc" {
  source = "git::https://github.com/vegito11/terraform-modules.git//modules/vpc"
  
  region               = var.region
  vpc_cidr             = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  environment          = var.environment
  additional_tags      = var.tags
  eks_cluster_name     = var.cluster_name
  public_subnets       = var.public_subnets
  private_subnets      = var.private_subnets
  nat_enabled          = false   ## true to add NAT to private subnet
}