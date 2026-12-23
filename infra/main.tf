module "network" {
  source             = "./modules/network"
  project_name       = var.project_name
  my_ip_cidr         = var.my_ip_cidr
  enable_nat_gateway = var.enable_nat_gateway
}

module "ecr" {
  source       = "./modules/ecr"
  project_name = var.project_name
}

module "secrets" {
  source       = "./modules/secrets"
  project_name = var.project_name
}

module "ec2" {
  source            = "./modules/ec2"
  project_name      = var.project_name
  instance_type     = var.instance_type
  subnet_id         = module.network.public_subnet_id
  security_group_id = module.network.ec2_sg_id
  enable_eip        = var.enable_ec2_eip
}

module "db" {
  source       = "./modules/db"
  project_name = var.project_name
  vpc_id       = module.network.vpc_id
  subnet_ids   = module.network.all_subnet_ids
  ec2_sg_id    = module.network.ec2_sg_id
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = var.state_bucket_name
}