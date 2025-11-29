<h1 align="center">🚀 Cloud-Based File Storage System (AWS)</h1>

<div align="center">

![Cloud Storage Logo](https://img.shields.io/badge/AWS-Cloud%20Storage-orange?style=for-the-badge&logo=amazonaws&logoColor=white)

[![Lambda](https://img.shields.io/badge/AWS-Lambda-FF9900?style=flat&logo=awslambda&logoColor=white)](https://aws.amazon.com/lambda)
[![API Gateway](https://img.shields.io/badge/API-Gateway-orange?style=flat&logo=amazonaws&logoColor=white)](https://aws.amazon.com/api-gateway)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-5C4EE5?style=flat&logo=terraform&logoColor=white)](https://terraform.io)
[![GitHub Actions](https://img.shields.io/badge/GitHub-Actions-blue?style=flat&logo=githubactions&logoColor=white)](https://github.com/)
[![CloudWatch](https://img.shields.io/badge/AWS-CloudWatch-FF4F8B?style=flat&logo=amazoncloudwatch&logoColor=white)](https://aws.amazon.com/cloudwatch)

A scalable, secure, production-grade cloud storage backend using AWS Services, Terraform, Lambda, API Gateway & CI/CD automation.

[🌟 Features](#-features) • [🛠 Tech Stack](#-tech-stack) • [🏗 Architecture](#-architecture-diagram) • [🚀 Deployment](#-deployment) • [📚 API Usage](#-api-usage)

</div>

## 📋 Table of Contents
- [🌟 Features](#-features)
- [🛠 Tech Stack](#-tech-stack)
- [🏗 Architecture Diagram](#-architecture-diagram)
- [📂 Project Structure](#-project-structure)
- [🚀 Deployment](#-deployment)
- [📚 API Usage](#-api-usage)
- [📈 Terraform Outputs](#-terraform-outputs)
- [🔒 Security Best Practices](#-security-best-practices)
- [👨‍💻 Author](#-author)
- [⭐ Support](#-support)

## 🌟 Features

### 🔐 Secure Object Storage (Amazon S3)
- Fully private bucket
- SSE encryption (AES-256 / KMS)
- Versioning support
- Lifecycle rules for log/temp cleanup

### ⚡ Serverless API (AWS Lambda + API Gateway)
- Generates **pre-signed PUT/GET URLs**
- Handles large uploads efficiently
- Pay-per-execution, zero maintenance

### 🖥 Optional Worker Layer (EC2 + ASG + ALB)
- Auto-scaling background workers
- File processing (compression, scanning, thumbnails)

### 🗄 Metadata Database (RDS PostgreSQL)
- File metadata: size, type, timestamps
- Private subnet deployment

### 📊 Monitoring (CloudWatch)
- Lambda logs
- API Gateway metrics
- Custom alarms

### 🔧 Terraform Infrastructure
- 100% IaC
- Modular
- Reusable across environments

### 🔄 CI/CD Automation
- GitHub Actions workflow:
  ✔ Terraform validate  
  ✔ Terraform plan  
  ✔ Auto-build Lambda zip  

## 🏗 Architecture Diagram

        ┌──────────────────────────┐
        │        API Client        │
        └──────────────┬───────────┘
                       │  POST /presign
                       ▼
             ┌──────────────────────┐
             │   API Gateway (HTTP) │
             └────────────┬─────────┘
                          │ invokes
                          ▼
                ┌──────────────────┐
                │   AWS Lambda     │
                │ (Presign URLs)   │
                └───────┬──────────┘
                        │ returns URL
                        ▼
             ┌────────────────────────┐
             │     Amazon S3 Bucket   │
             └────────────────────────┘

## 📂 Project Structure

cloud-file-storage-aws/

├── README.md

├── .gitignore

├── terraform/

│ ├── backend.tf

│ ├── provider.tf

│ ├── variables.tf

│ ├── terraform.tfvars.example

│ ├── main.tf

│ ├── s3.tf

│ ├── iam.tf

│ ├── lambda.tf

│ ├── rds.tf

│ ├── ec2_asg_elb.tf

│ ├── cloudwatch.tf

│ ├── outputs.tf

│ └── modules/

├── lambda/

│ ├── src/app.py

│ └── requirements.txt

├── scripts/

│ └── build_lambda.sh

├── .github/workflows/

│ ├── terraform.yml

│ └── ci.yml

└── docs/

└── architecture-diagram.md



## 🛠 Tech Stack

### ☁ AWS Services
| Layer | Services |
|-------|----------|
| Compute | AWS Lambda, EC2, Auto Scaling |
| Storage | Amazon S3, Amazon RDS (PostgreSQL) |
| Networking | API Gateway, ALB, VPC |
| Monitoring | CloudWatch Logs, Metrics |
| IAM | Policies, Roles, Access Control |

### 🧰 Infrastructure
- Terraform  
- GitHub Actions  

### 💻 Languages
- Python (Lambda)
- Bash (Scripts)
- HCL (Terraform)

## 🚀 Deployment

### 1️⃣ Build Lambda Package
```bash
bash scripts/build_lambda.sh


2️⃣ Deploy Terraform Infra
cd terraform
terraform init
terraform apply -auto-approve


📚 API Usage
📤 Generate Upload URL
POST /presign

{
  "action": "put",
  "key": "uploads/photo.png"
}


📥 Generate Download URL
{
  "action": "get",
  "key": "uploads/photo.png"
}


📈 Terraform Outputs
| Output       | Description                          |
| ------------ | ------------------------------------ |
| api_endpoint | API Gateway Base URL                 |
| s3_bucket    | S3 Bucket Name                       |
| rds_endpoint | PostgreSQL DB Endpoint               |
| alb_dns      | Load Balancer DNS (optional workers) |


🔒 Security Best Practices

Use AWS Secrets Manager for credentials

Enable S3 Block Public Access

Avoid 0.0.0.0/0 in security groups

Use Multi-AZ for RDS

Enforce IAM least privilege

Enable CloudTrail logging

👨‍💻 Author

Nirbhik Yadav
Cloud • DevOps • AWS • Terraform • Automation

⭐ Support

If you liked this project, please ⭐ star the repository!

