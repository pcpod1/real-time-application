resource "azurerm_service_plan" "func" {
  name                = var.function_app_plan_name
  location            = local.location
  resource_group_name = local.rg
  os_type             = "Linux"
  sku_name            = var.function_app_sku
  tags                = local.tags
}

resource "azurerm_linux_function_app" "main" {
  name                       = var.function_app_name
  location                   = local.location
  resource_group_name        = local.rg
  service_plan_id            = azurerm_service_plan.func.id
  storage_account_name       = azurerm_storage_account.main.name
  storage_account_access_key = azurerm_storage_account.main.primary_access_key
  https_only                 = true

  identity {
    type         = "SystemAssigned, UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.app.id]
  }

  site_config {
    always_on       = true
    ftps_state      = "Disabled"
    min_tls_version = "1.2"
    vnet_route_all_enabled = true

    application_insights_connection_string = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=app-insights-connection-string)"

    application_stack {
      java_version = "21"
    }
  }

  app_settings = {
    "APPLICATIONINSIGHTS_CONNECTION_STRING" = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=app-insights-connection-string)"
    "FUNCTIONS_WORKER_RUNTIME"              = "java"
    "FUNCTIONS_EXTENSION_VERSION"           = "~4"

    "SPRING_DATASOURCE_URL"      = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=db-url)"
    "SPRING_DATASOURCE_USERNAME" = var.db_admin_username
    "SPRING_DATASOURCE_PASSWORD" = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=db-password)"

    "APP_JWT_SECRET" = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=jwt-secret)"
  }

  tags = local.tags
}

# VNet integration — shares subnet with Web App
resource "azurerm_app_service_virtual_network_swift_connection" "func" {
  app_service_id = azurerm_linux_function_app.main.id
  subnet_id      = data.azurerm_subnet.app.id
}
