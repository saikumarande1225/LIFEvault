output "resource_group_name" {
  description = "Resource group containing this environment."
  value       = azurerm_resource_group.main.name
}

output "api_url" {
  description = "HTTPS URL of the public API app."
  value       = "https://${azurerm_linux_web_app.api.default_hostname}"
}

output "api_managed_identity_principal_id" {
  description = "System-assigned identity principal ID for narrowly scoped Azure role assignments."
  value       = azurerm_linux_web_app.api.identity[0].principal_id
}

output "postgres_fqdn" {
  description = "Private PostgreSQL server FQDN; accessible from the integrated VNet."
  value       = azurerm_postgresql_flexible_server.main.fqdn
}

output "postgres_database_name" {
  description = "Application database name."
  value       = azurerm_postgresql_flexible_server_database.main.name
}

output "storage_account_name" {
  description = "Private document storage account name."
  value       = azurerm_storage_account.main.name
}

output "storage_container_name" {
  description = "Private document container name."
  value       = azurerm_storage_container.documents.name
}

output "key_vault_uri" {
  description = "Private Key Vault URI."
  value       = azurerm_key_vault.main.vault_uri
}

output "document_wrapping_key_id" {
  description = "Key Vault key ID for envelope-encryption integrations."
  value       = azurerm_key_vault_key.document_wrapping.id
}

output "application_insights_name" {
  description = "Workspace-based Application Insights resource name."
  value       = azurerm_application_insights.main.name
}
