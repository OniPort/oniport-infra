variable "project_name"      { type = string }
variable "instance_type"     { type = string }
variable "subnet_id"         { type = string }
variable "security_group_id" { type = string }
variable "enable_eip"        { type = bool }
variable "key_name"          { type = string; default = "oniport-key" }