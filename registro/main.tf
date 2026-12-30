terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# Configuración del proveedor Azure
provider "azurerm" {
  features {}
  subscription_id = "69e6da94-5b24-43e2-bc87-34c111adbee5"
}

resource "azurerm_resource_group" "resource_group" {
  name     = "azure-functions-test-rg"
  location = "eastus2"
}

module "azurefunctions" {
  source = "aminespinoza/azurefunctions/azurerm"
  # insert the required variables here
  rg_name                   = azurerm_resource_group.resource_group.name
  rg_location               = azurerm_resource_group.resource_group.location
  storage_account_name      = "functionsapptest27"
  app_service_name          = "azure-functions-test-service-plan"
  function_name             = "curso-platzi-function"
  storage_account_tier      = "Standard"
  storage_replication_type  = "LRS"
  app_service_plan_sku_tier = "Basic"
  app_service_plan_sku_size = "B2"
  # version                   = "1.0.0"
}