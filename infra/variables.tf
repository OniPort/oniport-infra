variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "company_name" {
  type    = string
  default = "OniPort"
}

variable "project_name" {
  type    = string
  default = "oniport"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "owner_email" {
  type    = string
  default = "stephenoni.67@gmail.com"
}

variable "instance_type" {
  type    = string
  default = "t3.small"
}

variable "my_ip_cidr" {
  description = "allowed IPs range to access ec2 instance"
  type        = string
  default     = "0.0.0.0/0"
}

variable "state_bucket_name" {
  type    = string
  default = "oniport-terraform-state-bucket"
}

variable "enable_nat_gateway" {
  description = "enable or disable NAT Gateway"
  type        = bool
  default     = false
}

variable "enable_ec2_eip" {
  description = "enable or disable static Elastic IP for ec2"
  type        = bool
  default     = false
}