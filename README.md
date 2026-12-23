# oniport-infra

Terraform infrastructure repository for **OniPort**.

This repo manages the AWS cloud foundation for the project, including networking (VPC, subnets, security groups, optional NAT Gateway), S3 remote state locking, ECR repositories, an EC2 server for K3s, RDS PostgreSQL, and AWS Secrets Manager.