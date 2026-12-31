terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

# Configuración del proveedor Azure cuenta Luis
provider "azurerm" {
  features {}
  subscription_id = "69e6da94-5b24-43e2-bc87-34c111adbee5"
}

resource "azurerm_resource_group" "rg" {
  name     = "cicd-group"
  location = "eastus2"
}

import {
  to = azurerm_storage_account.storage
  id = "/subscriptions/***/resourceGroups/cicd-group/providers/Microsoft.Storage/storageAccounts/continousdeploymentlb/blobServices/default/containers/platzimorelia"
}

import {
  to = azurerm_storage_account.storage
  id = "/subscriptions/***/resourceGroups/cicd-group/providers/Microsoft.Storage/storageAccounts/continousdeploymentlb/blobServices/default/containers/oscarbarajas"
}

resource "azurerm_storage_account" "storage" {
  name                            = "continousdeploymentlb"
  resource_group_name             = azurerm_resource_group.rg.name
  location                        = azurerm_resource_group.rg.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false
}
/*
resource "azurerm_storage_container" "container_luis" {
  name                  = "platzimorelia"
  storage_account_id    = azurerm_storage_account.storage.id
  container_access_type = "private"
}

resource "azurerm_storage_container" "container_oscar" {
  name                  = "oscarbarajas"
  storage_account_id    = azurerm_storage_account.storage.id
  container_access_type = "private"
}*/