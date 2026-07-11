resource "azurerm_service_plan" "web" {
  name                = var.web_app_plan_name
  location            = local.location
  resource_group_name = local.rg
  os_type             = "Linux"
  sku_name            = var.web_app_sku
  tags                = local.tags
}

resource "azurerm_linux_web_app" "main" {
  name                = var.web_app_name
  location            = local.location
  resource_group_name = local.rg
  service_plan_id     = azurerm_service_plan.web.id
  https_only          = true

  identity {
    type         = "SystemAssigned, UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.app.id]
  }

  site_config {
    always_on        = true
    ftps_state       = "Disabled"
    http2_enabled    = true
    min_tls_version  = "1.2"

    application_stack {
      java_server         = "JAVA"
      java_server_version = "21"
      java_version        = "21"
    }

    health_check_path = "/actuator/health"
  }

  app_settings = {
    "APPLICATIONINSIGHTS_CONNECTION_STRING"      = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=app-insights-connection-string)"
    "ApplicationInsightsAgent_EXTENSION_VERSION" = "~3"

    "SPRING_DATASOURCE_URL"      = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=db-url)"
    "SPRING_DATASOURCE_USERNAME" = var.db_admin_username
    "SPRING_DATASOURCE_PASSWORD" = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=db-password)"

    "SPRING_JPA_HIBERNATE_DDL_AUTO"           = "none"
    "SPRING_JPA_PROPERTIES_HIBERNATE_DIALECT" = "org.hibernate.dialect.PostgreSQLDialect"

    "APP_JWT_SECRET"                  = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=jwt-secret)"
    "APP_JWT_ACCESS_TOKEN_EXPIRY_MS"  = "900000"
    "APP_JWT_REFRESH_TOKEN_EXPIRY_MS" = "604800000"

    "APP_UPLOAD_DIR" = "/uploads"

    "MANAGEMENT_ENDPOINTS_WEB_EXPOSURE_INCLUDE" = "health,info"
    "JAVA_OPTS"                                 = "-Xms256m -Xmx512m -XX:+UseContainerSupport"
    "WEBSITES_ENABLE_APP_SERVICE_STORAGE"       = "false"
  }

  storage_account {
    name         = "uploads"
    type         = "AzureFiles"
    account_name = azurerm_storage_account.main.name
    share_name   = azurerm_storage_share.uploads.name
    access_key   = azurerm_storage_account.main.primary_access_key
    mount_path   = "/uploads"
  }

  logs {
    http_logs {
      retention_in_days = 7
    }
    application_logs {
      file_system_level = "Information"
    }
  }

  tags = local.tags
}

# VNet integration — uses same subnet as Function App
resource "azurerm_app_service_virtual_network_swift_connection" "web" {
  app_service_id = azurerm_linux_web_app.main.id
  subnet_id      = data.azurerm_subnet.app.id
}
