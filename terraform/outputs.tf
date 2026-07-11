# ── Identity ──────────────────────────────────────────────────────────────────

output "identity_client_id" {
  description = "Client ID of the user-assigned managed identity"
  value       = azurerm_user_assigned_identity.app.client_id
}

output "identity_principal_id" {
  description = "Principal ID of the user-assigned managed identity"
  value       = azurerm_user_assigned_identity.app.principal_id
}

# ── Web App ───────────────────────────────────────────────────────────────────

output "web_app_url" {
  description = "Web App default hostname"
  value       = "https://${azurerm_linux_web_app.main.default_hostname}"
}

output "web_app_principal_id" {
  description = "System-assigned identity principal ID of the Web App"
  value       = azurerm_linux_web_app.main.identity[0].principal_id
}

# ── Function App ──────────────────────────────────────────────────────────────

output "function_app_url" {
  description = "Function App default hostname"
  value       = "https://${azurerm_linux_function_app.main.default_hostname}"
}

output "function_app_principal_id" {
  description = "System-assigned identity principal ID of the Function App"
  value       = azurerm_linux_function_app.main.identity[0].principal_id
}

# ── Application Insights ──────────────────────────────────────────────────────

output "app_insights_connection_string" {
  description = "Application Insights connection string"
  value       = azurerm_application_insights.main.connection_string
  sensitive   = true
}

output "app_insights_instrumentation_key" {
  description = "Application Insights instrumentation key"
  value       = azurerm_application_insights.main.instrumentation_key
  sensitive   = true
}

# ── Key Vault ─────────────────────────────────────────────────────────────────

output "key_vault_uri" {
  description = "Key Vault URI"
  value       = azurerm_key_vault.main.vault_uri
}

# ── Storage ───────────────────────────────────────────────────────────────────

output "storage_account_name" {
  description = "Storage account name"
  value       = azurerm_storage_account.main.name
}

# ── Database ──────────────────────────────────────────────────────────────────

output "db_fqdn" {
  description = "PostgreSQL Flexible Server FQDN (private)"
  value       = azurerm_postgresql_flexible_server.main.fqdn
}
