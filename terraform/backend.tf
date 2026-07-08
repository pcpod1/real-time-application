backend "azurerm" {
    resource_group_name  = data.azurerm_resource_group.rg.name
    storage_account_name = "sa-${local.resource_name}"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }