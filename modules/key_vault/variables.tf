variable "name" {
  description = "Globally unique Key Vault name."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name."
  type        = string
}

variable "soft_delete_retention_days" {
  description = "Soft delete retention period in days (7-90)."
  type        = number
  default     = 30
}

variable "purge_protection_enabled" {
  description = "Enable purge protection (recommended true for prod)."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Mandatory governance tags."
  type        = map(string)
  default     = {}
}
