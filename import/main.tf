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

import {
  to = azurerm_storage_account.mi_cuenta
  id = "/subscriptions/69e6da94-5b24-43e2-bc87-34c111adbee5/resourceGroups/logsGroup/providers/Microsoft.Storage/storageAccounts/logstorageaccount27"
}

resource "azurerm_storage_account" "mi_cuenta" {
  name                     = "logstorageaccount27"
  resource_group_name      = "logsGroup"
  location                 = "mexicocentral"
  account_tier             = "Standard"
  account_replication_type = "LRS"
}