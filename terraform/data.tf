# ── Pre-existing resources — referenced via data sources, never managed by Terraform ──

data "azurerm_resource_group" "main" {
  name = local.rg_name
}

data "azurerm_resource_group" "vnet" {
  name = local.vnet_rg
}

data "azurerm_virtual_network" "main" {
  name                = local.vnet_name
  resource_group_name = data.azurerm_resource_group.vnet.name
}

# Shared subnet — Function App and Web App VNet integration
data "azurerm_subnet" "app" {
  name                 = local.subnet_name
  virtual_network_name = data.azurerm_virtual_network.main.name
  resource_group_name  = data.azurerm_resource_group.vnet.name
}

# Dedicated delegated subnet — PostgreSQL Flexible Server only
data "azurerm_subnet" "psql" {
  name                 = var.psql_subnet_name
  virtual_network_name = data.azurerm_virtual_network.main.name
  resource_group_name  = data.azurerm_resource_group.vnet.name
}
