# AWS Base VPC with Terragrunt

## 📌 Overview
This project provisions a **production-ready base VPC in AWS** using
**Terraform** and **Terragrunt**.

The VPC is designed as a **foundational networking layer** to support:
- Kubernetes (EKS)
- Application workloads
- Databases
- Internal services

It follows AWS best practices for **subnet segmentation**, **high availability**
and **controlled internet access**.

---

## 🏗️ Architecture

AWS Account  
→ VPC  
→ Public / Private / Intra / Database subnets  
→ NAT Gateway (centralized)

### Key characteristics:
- Multi-AZ design
- Centralized outbound internet access
- Kubernetes-ready subnet tagging
- Database isolation

---

## 🌐 Network Topology

| Subnet Type | Purpose |
|------------|--------|
| Public | Load balancers, ingress |
| Private | Application / EKS workloads |
| Intra | Internal services, control-plane |
| Database | RDS / data services |

---

## ☁️ Cloud Provider
- **Amazon Web Services (AWS)**

---

## 🛠️ Technologies Used
- Terraform
- Terragrunt
- terraform-aws-modules/vpc
- AWS VPC
- AWS NAT Gateway

---

## 📂 Repository Structure

```text
networking/
└── aws-base-vpc/
    ├── env.hcl
    └── terragrunt.hcl

## 🌍 Multi-Cloud Perspective

This solution is implemented in AWS because:
- Native service fit
- Operational maturity
- Cost model

In Azure / GCP, this would differ by:
- Service choice
- IAM model
- Networking constraints
