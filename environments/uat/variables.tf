variable "location" {
  description = "Primary Azure deployment region."
  type        = string
}

variable "environment" {
  description = "Environment identifier (dev, uat, prod)."
  type        = string
}

variable "workload" {
  description = "Short workload identifier used in naming."
  type        = string
}

variable "owner" {
  description = "Team or owner tag value."
  type        = string
}

variable "cost_center" {
  description = "Cost center tag value for FinOps allocation."
  type        = string
}

variable "vnet_cidr" {
  description = "Spoke VNet CIDR range."
  type        = string
}

variable "app_subnet_cidr" {
  description = "Application subnet CIDR range."
  type        = string
}

variable "data_subnet_cidr" {
  description = "Data/Private Endpoint subnet CIDR range."
  type        = string
}

variable "storage_account_name" {
  description = "Globally unique Storage Account name."
  type        = string
}

variable "storage_replication_type" {
  description = "Storage replication type."
  type        = string
}

variable "key_vault_name" {
  description = "Globally unique Key Vault name."
  type        = string
}

variable "log_retention_days" {
  description = "Log Analytics retention in days."
  type        = number
}

variable "purge_protection_enabled" {
  description = "Enable Key Vault purge protection."
  type        = bool
}

variable "vm_size" {
  description = "Optional workload VM SKU."
  type        = string
  default     = "Standard_B2s"
}

variable "deploy_sample_vm" {
  description = "Toggle optional sample Linux VM deployment."
  type        = bool
  default     = false
}

variable "ssh_public_key" {
  description = "SSH public key for optional sample VM."
  type        = string
  default     = ""
  sensitive   = true
}
