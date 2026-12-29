terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

# Configuración del proveedor Azure
provider "azurerm" {
  features {}
  subscription_id = "69e6da94-5b24-43e2-bc87-34c111adbee5"
}

resource "azurerm_resource_group" "rg" {
  name     = var.rg_nombre
  location = "mexicocentral"
}

output "nombre_rg_output" {
  value = azurerm_resource_group.rg.location
}