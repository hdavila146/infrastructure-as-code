# Azure Hub-and-Spoke Networking with Terragrunt

## 📌 Overview
This project implements a **Hub-and-Spoke network topology in Microsoft Azure**
using **Terraform** and **Terragrunt**.

The spoke Virtual Network is designed to host **AKS workloads** and is peered
to a central **Hub VNet** that provides **shared connectivity** and
**internet egress**.

This pattern is commonly used in **enterprise Azure environments**
to centralize networking, security, and outbound access.

---

## 🏗️ Architecture

Spoke VNet (AKS)  
→ VNet Peering  
→ Hub VNet (Shared Services & Internet)

### Key characteristics:
- Centralized hub network
- Spoke isolation
- Controlled routing
- Scalable multi-environment design

---

## 🌐 Network Topology

| Component | Description |
|---------|-------------|
| Hub VNet | Central network providing internet access |
| Spoke VNet | AKS workload network |
| VNet Peering | Private connectivity between hub and spoke |
| Route Tables | Control outbound routing |
| NSGs | Subnet-level security |

---

## ☁️ Cloud Provider
- **Microsoft Azure**
- Region: **East US 2**

---

## 🛠️ Technologies Used
- Terraform
- Terragrunt
- Azure Virtual Network (VNet)
- VNet Peering
- Route Tables
- Network Security Groups (NSG)

---

## 📂 Repository Structure

```text
networking/
└── azure-hub-spoke/
    ├── region.hcl
    ├── env.hcl
    └── aks-spoke/
        └── terragrunt.hcl

### VNet Peering Design
- Spoke initiates peering to hub
- Hub controls egress
- No spoke-to-spoke routing

## 🌍 Multi-Cloud Perspective

This solution is implemented in AWS because:
- Native service fit
- Operational maturity
- Cost model

In Azure / GCP, this would differ by:
- Service choice
- IAM model
- Networking constraints

