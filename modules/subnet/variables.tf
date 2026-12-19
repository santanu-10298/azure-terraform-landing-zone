variable "name" {
  description = "Subnet name."
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name."
  type        = string
}

variable "virtual_network_name" {
  description = "Parent VNet name."
  type        = string
}

variable "address_prefixes" {
  description = "Subnet CIDR prefixes."
  type        = list(string)
}

variable "service_endpoints" {
  description = "Service endpoints enabled on the subnet."
  type        = list(string)
  default     = []
}

variable "network_security_group_id" {
  description = "Optional NSG ID to associate with the subnet."
  type        = string
  default     = null
}
