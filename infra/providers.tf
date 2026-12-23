terraform {
  required_version = ">= 1.5.0"

#  backend "s3" {
#    bucket       = "oniport-terraform-state-bucket" # Must already exist & be globally unique
#    key          = "oniport-infra/terraform.tfstate"
#    region       = "us-east-1"
#    encrypt      = true
#    use_lockfile = true # Native S3 state locking (no DynamoDB table needed)
#  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Company     = var.company_name
      Project     = var.project_name
      Environment = var.environment
      Owner       = var.owner_email
      ManagedBy   = "Terraform"
    }
  }
}