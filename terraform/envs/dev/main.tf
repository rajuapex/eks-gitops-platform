module "vpc" {
  source = "../../modules/vpc"
  cidr_block = "10.0.0.0/16"
}

module "eks" {
  source = "../../modules/eks"
  cluster_name = "eks-dev"
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.subnet_ids
  desired_size = 1
}
