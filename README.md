<div align="center">

# Azure Enterprise Landing Zone (Terraform)

**Modular Hub-Spoke Azure Landing Zone across `dev`, `uat`, and `prod` environments**

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.9-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Security](https://img.shields.io/badge/Checkov-Compliant-10B981?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-00D2FF?style=for-the-badge)

</div>

---

## Architecture Overview (Hub-Spoke)

```mermaid
graph TD
  TF["Terraform Root Environments"] --> Dev["dev (10.10.0.0/16)"]
  TF --> Uat["uat (10.20.0.0/16)"]
  TF --> Prod["prod (10.30.0.0/16)"]

  subgraph Spoke["Workload Spoke Composition"]
    RG["Resource Group"]
    VNet["Virtual Network"]
    Sub["App / Data / Mgmt Subnets"]
    NSG["Network Security Groups"]
    KV["Azure Key Vault (RBAC)"]
    ST["Storage Account (TLS 1.2)"]
    LA["Log Analytics Workspace"]
    VM["Linux Virtual Machine"]
  end

  Dev --> RG
  Uat --> RG
  Prod --> RG
  RG --> VNet
  VNet --> Sub
  Sub --> NSG
  RG --> KV
  RG --> ST
  RG --> LA
  Sub --> VM
  KV --> LA
  ST --> LA
```

## Repository Structure

```text
azure-terraform-landing-zone/
├── .gitignore
├── .tflint.hcl
├── LICENSE
├── README.md
├── docs/
│   └── architecture.md
├── modules/
│   ├── key_vault/
│   ├── log_analytics/
│   ├── network_security_group/
│   ├── resource_group/
│   ├── storage_account/
│   ├── subnet/
│   ├── virtual_machine/
│   └── virtual_network/
└── environments/
    ├── dev/
    │   ├── backend.tf
    │   ├── main.tf
    │   ├── outputs.tf
    │   ├── providers.tf
    │   ├── terraform.tfvars.example
    │   └── variables.tf
    ├── uat/
    │   └── ...
    └── prod/
        └── ...
```

## Security &amp; Governance Built In

- **Remote State Isolation:** Separate Azure Storage backend state key per environment (`dev.tfstate`, `uat.tfstate`, `prod.tfstate`) using OIDC (`use_oidc = true`).
- **Storage Hardening:** HTTPS-only traffic, minimum TLS 1.2, disabled public blob access, versioning enabled.
- **Key Vault RBAC:** RBAC authorization mode, soft-delete retention (7-90 days), purge protection enabled for `prod`.
- **Network Segmentation:** Explicit subnet-level NSGs with zero public IP exposure on workload NICs.
- **Mandatory Tagging:** `Environment`, `Owner`, `CostCenter`, and `ManagedBy = "Terraform"` propagated to every resource.

## Quick Start

```bash
# 1. Select target environment
cd environments/dev

# 2. Create local tfvars from template (never commit real *.tfvars)
cp terraform.tfvars.example terraform.tfvars

# 3. Authenticate with Azure (or use OIDC in CI/CD)
az login

# 4. Initialize, format-check, validate, and plan
terraform init
terraform fmt -check -recursive ../../
terraform validate
terraform plan -var-file="terraform.tfvars" -out="dev.tfplan"
```

## Related Portfolio Repositories

- [azure-devsecops-pipelines](https://github.com/santanu-10298/azure-devsecops-pipelines) — Multi-stage CI/CD templates for this landing zone
- [azure-cloud-migration-blueprint](https://github.com/santanu-10298/azure-cloud-migration-blueprint) — CAF wave migration framework &amp; runbooks
- [azure-finops-governance-automation](https://github.com/santanu-10298/azure-finops-governance-automation) — Policy-as-Code, FinOps &amp; KQL observability
