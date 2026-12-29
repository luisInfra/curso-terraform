terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
    azurecaf = {
      source  = "aztfmod/azurecaf"
      version = "2.0.0"
    }
  }
}

# Configuración del proveedor Azure rm
provider "azurerm" {
  features {}
  subscription_id = "69e6da94-5b24-43e2-bc87-34c111adbee5"
}

# Configuración del proveedor Azure caf
provider "azurecaf" {
}