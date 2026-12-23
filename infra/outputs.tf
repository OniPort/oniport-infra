output "ec2_public_ip" {
  value = module.ec2.public_ip
}

output "nat_public_ip" {
  value = module.network.nat_public_ip
}

output "ecr_frontend_url" {
  value = module.ecr.frontend_repo_url
}

output "ecr_backend_url" {
  value = module.ecr.backend_repo_url
}

output "rds_endpoint" {
  value = module.db.db_endpoint
}

output "rds_secret_arn" {
  value = module.db.db_secret_arn
}

output "app_secret_name" {
  value = module.secrets.secret_name
}