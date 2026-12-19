output "resource_group_name" {
  value = module.rg.name
}

output "vnet_id" {
  value = module.vnet.id
}

output "log_analytics_workspace_id" {
  value = module.law.id
}

output "storage_account_name" {
  value = module.storage.name
}

output "key_vault_uri" {
  value = module.key_vault.vault_uri
}
