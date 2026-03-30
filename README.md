📦 EKS GitOps Platform

Production-ready Kubernetes platform on Amazon Web Services using Terraform, GitOps, and CI/CD.

🚀 Overview

This project provisions and deploys a scalable Kubernetes platform using:

Amazon EKS (managed Kubernetes)
Terraform (infrastructure as code)
GitOps with Argo CD
CI/CD via GitHub Actions
Helm for application deployment

Supports multi-environment setup (dev / test / prod).

🏗️ Architecture
Visual

Flow
📁 Project Structure
eks-gitops-platform/
├── terraform/        # EKS, VPC, infrastructure
├── helm/             # Helm charts (apps)
├── gitops/           # ArgoCD app configs
├── .github/          # CI/CD pipelines
└── docs/             # diagrams
⚙️ Tech Stack
AWS (EKS, VPC, ECR, ALB)
Terraform
Kubernetes
Helm
ArgoCD
GitHub Actions
Docker
🔧 Setup
1. Configure AWS
aws configure
2. Deploy Infrastructure
cd terraform/envs/dev
terraform init
terraform apply
3. Connect to Cluster
aws eks update-kubeconfig --region us-east-1 --name eks-dev
4. Deploy Application
kubectl apply -f gitops/apps/dev/app.yaml
🔄 CI/CD Flow
Push code to GitHub
GitHub Actions builds Docker image
Image pushed to ECR
Helm values updated
ArgoCD deploys automatically to EKS
🌍 Environments
Env	Purpose
Dev	Development
Test	QA / Testing
Prod	Production
🔐 Security
IAM Roles for Service Accounts (IRSA)
Secrets via AWS Secrets Manager
No hardcoded credentials
📈 What This Project Demonstrates
Built EKS infrastructure using Terraform modules
Implemented GitOps deployment model
Designed CI/CD pipeline with GitHub Actions
Deployed apps using Helm charts
Integrated AWS services (ALB, ECR, DNS)