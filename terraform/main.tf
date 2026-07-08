locals {
  resource_name = "hostelapp-d-azuw"
}


resource "azurerm_log_analytics_workspace" "Law" {
  name                = "la-${local.resource_name}"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_application_insights" "ai" {
  name                = "ai-${local.resource_name}"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  application_type    = "java"
  workspace_id = azurerm_log_analytics_workspace.Law.id
}

resource "azurerm_user_assigned_identity" "umi" {
  location            = data.azurerm_resource_group.rg.location
  name                = "umi-${local.resource_name}"
  resource_group_name = data.azurerm_resource_group.rg.name
}