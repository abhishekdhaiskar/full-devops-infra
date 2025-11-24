variable "cluster_name" { type = string }
variable "region" { type = string }
variable "vpc_id" { type = string }
variable "public_subnet_ids" { type = list(string) }
variable "private_subnet_ids" { type = list(string) }
variable "node_group_instance_type" { type = string }
variable "node_group_desired_capacity" { type = number }
variable "node_role_arn" { type = string }
