# Architecture Design Notes

## CIDR Allocation Plan

| Environment | Address Space | App Subnet | Data / PE Subnet | Ops / Mgmt Subnet |
| :--- | :--- | :--- | :--- | :--- |
| Hub (Shared) | `10.0.0.0/16` | `10.0.1.0/24` (Shared) | `10.0.2.0/24` (Firewall) | `10.0.3.0/26` (Bastion) |
| `dev` Spoke | `10.10.0.0/16` | `10.10.1.0/24` | `10.10.2.0/24` | `10.10.3.0/24` |
| `uat` Spoke | `10.20.0.0/16` | `10.20.1.0/24` | `10.20.2.0/24` | `10.20.3.0/24` |
| `prod` Spoke | `10.30.0.0/16` | `10.30.1.0/24` | `10.30.2.0/24` | `10.30.3.0/24` |

## Naming Convention

Pattern: `<resource-type>-<workload>-<env>-<region>-<instance>`

Examples:
- Resource Group: `rg-platform-prod-centralindia-01`
- Virtual Network: `vnet-platform-prod-centralindia-01`
- Key Vault: `kv-plat-prod-ci-01` (globally unique, max 24 chars)
- Storage Account: `stplatprodci01` (lowercase alphanumeric, max 24 chars)
- Log Analytics: `law-platform-prod-centralindia-01`

## State Management

- Separate remote state file per environment (`dev.tfstate`, `uat.tfstate`, `prod.tfstate`).
- State storage uses soft delete, versioning, TLS 1.2, and Azure RBAC via OIDC.
- Local `.tfstate` and real `.tfvars` files are strictly excluded via `.gitignore`.
