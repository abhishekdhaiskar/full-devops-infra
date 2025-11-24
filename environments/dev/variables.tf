variable "instance_class" {
  description = "RDS instance class type"
  type        = string
  default     = "db.t3.micro"
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "full-devops"
}
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "public_subnets" {
  type    = list(string)
  default = ["10.0.1.0/24"]
}
variable "private_subnets" {
  type    = list(string)
  default = ["10.0.2.0/24"]
}
variable "db_password" {
  type      = string
  sensitive = true
  default   = "ChangeMe"
}
variable "db_username" {
  type    = string
  default = "admin"
}
variable "db_name" {
  type    = string
  default = "appdb"
}
variable "node_instance_type" {
  type    = string
  default = "t3.medium"
}
variable "node_desired" {
  type    = number
  default = 2
}
