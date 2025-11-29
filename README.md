# Cloud-Based File Storage System (AWS)


**Tech:** AWS (S3, EC2, RDS, IAM, Lambda, CloudWatch, ELB, Auto Scaling), Terraform, GitHub Actions


## Overview
This project implements a scalable file storage backend using S3 for storage, Lambda + API Gateway for serverless upload/download APIs, EC2 Auto Scaling behind an ALB for workers (optional), and an RDS instance for metadata. Terraform provisions the infrastructure. GitHub Actions automates Terraform plan/apply and CI checks.


## Features
- S3 buckets with encryption and lifecycle rules
- Lambda upload/download API (pre-signed URLs)
- API Gateway HTTP API in front of Lambda
- RDS (Postgres) for metadata
- EC2 Auto Scaling Group behind an ALB for background processing
- IAM roles with least privilege
- CloudWatch logs and alarms
- Terraform IaC
- GitHub Actions for CI/CD


## Quickstart
1. Fork/clone this repo.
2. Install Terraform (>=1.5) and AWS CLI.
3. Populate `terraform/terraform.tfvars` from `terraform/terraform.tfvars.example`.
4. `cd terraform` and run:
```bash
terraform init
terraform plan -out plan.tf
terraform apply plan.tf