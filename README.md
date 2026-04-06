# EKS CI/CD Pipeline: FastAPI & Terraform

A production-ready DevOps project demonstrating automated infrastructure provisioning and application deployment on AWS.

## 🚀 Overview
This project automates the deployment of a containerized FastAPI application to an **Amazon EKS (Elastic Kubernetes Service)** cluster. It utilizes a modern GitOps approach where infrastructure is managed via **Terraform** and deployments are handled by **GitHub Actions** using OIDC for secure, keyless authentication.

## 🏗️ Architecture
* **Infrastructure:** VPC, Public/Private Subnets, NAT Gateway, EKS Cluster (v1.32), and Managed Node Groups.
* **CI/CD:** GitHub Actions workflow that builds Docker images, pushes to **Amazon ECR**, and deploys to EKS.
* **Security:** OpenID Connect (OIDC) for GitHub-to-AWS identity federation and EKS Access Entries for RBAC.



## 🛠️ Tech Stack
* **Cloud:** AWS (EKS, ECR, VPC, IAM)
* **IaC:** Terraform
* **Containerization:** Docker
* **App Framework:** FastAPI (Python)
* **Orchestration:** Kubernetes
* **CI/CD:** GitHub Actions

## 📦 Getting Started
1. **Infrastructure:** Navigate to `/terraform` and run `terraform init` & `terraform apply`.
2. **Deployment:** Push any changes to the `main` branch to trigger the automated pipeline.
3. **Access:** The application is exposed via a Kubernetes LoadBalancer.

## 🧠 Key Challenges & Solutions
* **Manual to Automated:** Transitioned from manual `kubectl` updates to a fully automated CI/CD pipeline.
* **Identity Federation:** Implemented OIDC to eliminate the need for long-lived AWS Access Keys in GitHub Secrets.
* **EKS Access Management:** Leveraged the new EKS Access Entry API to programmatically authorize GitHub Actions as a Cluster Admin.
