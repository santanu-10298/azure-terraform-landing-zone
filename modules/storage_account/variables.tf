variable "name" {
  description = "Globally unique Storage Account name (lowercase alphanumeric)."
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

variable "account_tier" {
  description = "Storage account tier (Standard or Premium)."
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Replication strategy (LRS, ZRS, GRS, RAGRS)."
  type        = string
  default     = "ZRS"
}

variable "tags" {
  description = "Mandatory governance tags."
  type        = map(string)
  default     = {}
}
