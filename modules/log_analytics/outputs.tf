output "id" {
  description = "Log Analytics Workspace ID."
  value       = azurerm_log_analytics_workspace.this.id
}

output "workspace_id" {
  description = "Log Analytics Workspace GUID."
  value       = azurerm_log_analytics_workspace.this.workspace_id
}
