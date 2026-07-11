terraform {
  required_version = ">= 1.7"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.110"
    }
  }

  # backend "azurerm" {
  #   resource_group_name  = "rg-hostelapp-p-azuw"
  #   storage_account_name = "<tfstate-storage-account>"
  #   container_name       = "tfstate"
  #   key                  = "app.terraform.tfstate"
  # }
}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = true
      recover_soft_deleted_key_vaults = true
    }
  }
}

data "azurerm_client_config" "current" {}

locals {
  # "dev" → "d", "prod" → "p"
  e = var.environment == "prod" ? "p" : "d"

  # Pre-existing resource names — drive data sources in data.tf
  rg_name     = "rg-${var.app_name}-${local.e}-${var.region}"
  vnet_rg     = "rg-vnet-${local.e}-${var.region}"
  vnet_name   = "Vnet-${local.e}-${var.region}"
  subnet_name = "sn-${var.app_name}-${local.e}-${var.region}"

  # Convenience aliases from data sources
  rg       = data.azurerm_resource_group.main.name
  location = data.azurerm_resource_group.main.location

  tags = {
    application = var.app_name
    environment = var.environment
    managed_by  = "terraform"
  }
}
