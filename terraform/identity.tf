resource "azurerm_user_assigned_identity" "app" {
  name                = var.identity_name
  location            = local.location
  resource_group_name = local.rg
  tags                = local.tags
}
