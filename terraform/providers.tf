terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  subscription_id = data.azurerm_client_config.current.subscription_id
  client_id = data.azurerm_client_config.current.client_id
  client_secret = ""
  tenant_id = data.azurerm_client_config.current.tenant_id
  storage_use_azuread = true
  features {}
}

provider "azuread" {
  client_id = data.azurerm_client_config.current.client_id
  client_secret = ""
  tenant_id = data.azurerm_client_config.current.tenant_id
}