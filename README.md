# Full DevOps Infra (Terraform)

**What this project contains**
- Modular Terraform configuration to deploy an AWS-based DevOps infra:
  - VPC (public/private subnets, NAT, route tables)
  - ECR (container registry)
  - EKS cluster (managed) with node group & cluster autoscaler support
  - RDS (Postgres) in private subnets
  - IAM roles & policies for nodes and applications
  - S3 Remote state backend example (configuration commented)
- Example Kubernetes manifests for a sample web app
- Example GitHub Actions workflow to build & push Docker image to ECR and deploy to EKS
- `README` includes deployment steps and resume-friendly summary

**Default AWS region used in templates**: `ap-south-1` (you can change this in `terraform.tfvars`)

## Structure
```
.
├── modules
│   ├── vpc
│   ├── ecr
│   ├── eks
│   ├── rds
│   └── iam
├── environments
│   └── dev
│       ├── main.tf
│       ├── provider.tf
│       ├── variables.tf
│       └── terraform.tfvars
├── k8s
│   └── sample-app
├── .github
│   └── workflows
└── README.md
```

## Quick start (local testing - **do not run without verifying costs**)
1. Install Terraform (>= 1.4)
2. Configure AWS CLI credentials: `aws configure`
3. Edit `environments/dev/terraform.tfvars` and set values (db password, project name, region)
4. From `environments/dev`:
```bash
terraform init
terraform plan -out plan.tfplan
terraform apply "plan.tfplan"
```
5. After EKS is created, update kubeconfig:
```bash
aws eks --region ${REGION} update-kubeconfig --name ${local.cluster_name}
```
6. Build & push sample app using provided GitHub Actions or manually:
- Build Docker, push to ECR
- Update k8s manifest image tag and `kubectl apply -f k8s/sample-app/deployment.yaml`

## Resume bullets (copy to your resume)
- Built modular Terraform infrastructure provisioning for AWS including VPC, EKS, RDS (Postgres), ECR, and IAM with remote state readiness and autoscaling.
- Automated container delivery pipeline with GitHub Actions to build and push images to ECR and deploy to EKS.
- Implemented security best practices: private subnets for databases, IAM roles for service accounts, and least-privilege policies.

## Notes & Cost
This project creates paid AWS resources (EKS nodes, RDS). **Do not deploy in production or on your personal account without understanding costs.**

