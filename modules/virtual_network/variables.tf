variable "name" {
  description = "Virtual Network name."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "resource_group_name" {
  description = "Parent Resource Group name."
  type        = string
}

variable "address_space" {
  description = "CIDR blocks assigned to the VNet."
  type        = list(string)
}

variable "dns_servers" {
  description = "Optional custom DNS servers."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Mandatory governance tags."
  type        = map(string)
  default     = {}
}
