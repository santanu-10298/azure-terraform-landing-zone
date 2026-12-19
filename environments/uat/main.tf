locals {
  prefix = "${var.workload}-${var.environment}-${var.location}"
  common_tags = {
    Environment = upper(var.environment)
    Workload    = var.workload
    Owner       = var.owner
    CostCenter  = var.cost_center
    ManagedBy   = "Terraform"
  }
}

module "rg" {
  source   = "../../modules/resource_group"
  name     = "rg-${local.prefix}-01"
  location = var.location
  tags     = local.common_tags
}

module "law" {
  source              = "../../modules/log_analytics"
  name                = "law-${local.prefix}-01"
  location            = module.rg.location
  resource_group_name = module.rg.name
  retention_in_days   = var.log_retention_days
  tags                = local.common_tags
}

module "vnet" {
  source              = "../../modules/virtual_network"
  name                = "vnet-${local.prefix}-01"
  location            = module.rg.location
  resource_group_name = module.rg.name
  address_space       = [var.vnet_cidr]
  tags                = local.common_tags
}

module "nsg_app" {
  source              = "../../modules/network_security_group"
  name                = "nsg-app-${local.prefix}-01"
  location            = module.rg.location
  resource_group_name = module.rg.name
  tags                = local.common_tags
  security_rules = [
    {
      name                       = "Allow-HTTPS-From-VNet"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "VirtualNetwork"
      destination_address_prefix = "*"
    },
    {
      name                       = "Deny-All-Internet-Inbound"
      priority                   = 4096
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "Internet"
      destination_address_prefix = "*"
    }
  ]
}

module "snet_app" {
  source                    = "../../modules/subnet"
  name                      = "snet-app-${var.environment}"
  resource_group_name       = module.rg.name
  virtual_network_name      = module.vnet.name
  address_prefixes          = [var.app_subnet_cidr]
  service_endpoints         = ["Microsoft.Storage", "Microsoft.KeyVault"]
  network_security_group_id = module.nsg_app.id
}

module "snet_data" {
  source               = "../../modules/subnet"
  name                 = "snet-data-${var.environment}"
  resource_group_name  = module.rg.name
  virtual_network_name = module.vnet.name
  address_prefixes     = [var.data_subnet_cidr]
  service_endpoints    = ["Microsoft.Storage", "Microsoft.KeyVault"]
}

module "storage" {
  source                   = "../../modules/storage_account"
  name                     = var.storage_account_name
  location                 = module.rg.location
  resource_group_name      = module.rg.name
  account_replication_type = var.storage_replication_type
  tags                     = local.common_tags
}

module "key_vault" {
  source                   = "../../modules/key_vault"
  name                     = var.key_vault_name
  location                 = module.rg.location
  resource_group_name      = module.rg.name
  purge_protection_enabled = var.purge_protection_enabled
  tags                     = local.common_tags
}

module "sample_vm" {
  count               = var.deploy_sample_vm ? 1 : 0
  source              = "../../modules/virtual_machine"
  name                = "vm-${var.workload}-${var.environment}-01"
  location            = module.rg.location
  resource_group_name = module.rg.name
  subnet_id           = module.snet_app.id
  vm_size             = var.vm_size
  ssh_public_key      = var.ssh_public_key
  tags                = local.common_tags
}
