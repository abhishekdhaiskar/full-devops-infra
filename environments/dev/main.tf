locals {
  cluster_name = "${var.project_name}-eks"
}

module "vpc" {
  source = "../../modules/vpc"

  region          = var.region
  project_name    = var.project_name       # REQUIRED, missing earlier
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}


module "ecr" {
  source = "../../modules/ecr"
  name   = "${var.project_name}-repo"
  region = var.region
}

module "iam" {
  source       = "../../modules/iam"
  cluster_name = local.cluster_name
  region       = var.region
}

module "eks" {
  source                      = "../../modules/eks"
  cluster_name                = local.cluster_name
  region                      = var.region
  vpc_id                      = module.vpc.vpc_id
  public_subnet_ids           = module.vpc.public_subnet_ids
  private_subnet_ids          = module.vpc.private_subnet_ids
  node_group_instance_type    = var.node_instance_type
  node_group_desired_capacity = var.node_desired
  node_role_arn               = module.iam.node_role_arn
}

# RDS Security Group — SAFE ALLOW ONLY WITHIN VPC
resource "aws_security_group" "rds_sg" {
  name        = "rds_sg"
  description = "Allow DB access from VPC"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]   # allow only inside VPC
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-security-group"
  }
}

module "rds" {
  source         = "../../modules/rds"
  db_name        = var.db_name
  db_username    = var.db_username
  db_password    = var.db_password
  instance_class = var.instance_class
  subnet_ids     = module.vpc.private_subnet_ids
  region         = var.region
  vpc_sg_ids     = [aws_security_group.rds_sg.id]
}

output "ecr_url" {
  value = module.ecr.repository_url
}

output "eks_endpoint" {
  value = module.eks.cluster_endpoint
}

output "rds_endpoint" {
  value = module.rds.endpoint
}
