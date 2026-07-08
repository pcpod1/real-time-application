data "azurerm_resource_group" "rg" {
  name = "rg-${local.resource_name}"
}

data "azurerm_subnet" "subnet" {
  name                 = "sn-${local.resource_name}"
  virtual_network_name = "vnet-d-azuw"
  resource_group_name  = data.azurerm_resource_group.rg.name
}

data "azurerm_client_config" "current" {
}