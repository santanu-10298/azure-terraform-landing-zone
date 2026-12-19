variable "name" {
  description = "Virtual Machine name."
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

variable "subnet_id" {
  description = "Target subnet ID (no public IP attached)."
  type        = string
}

variable "vm_size" {
  description = "Azure VM SKU size."
  type        = string
  default     = "Standard_B2s"
}

variable "os_disk_type" {
  description = "OS disk storage account type."
  type        = string
  default     = "StandardSSD_LRS"
}

variable "admin_username" {
  description = "Administrator username."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key content."
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Mandatory governance tags."
  type        = map(string)
  default     = {}
}
