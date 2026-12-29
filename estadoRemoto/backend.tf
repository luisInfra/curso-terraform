terraform {
  backend "azurerm" {
    storage_account_name = "estadosterraformluis"
    container_name       = "states"
    key                  = "estados.tfstate"
    #sas_token = "value"        #Como es un dato sensible se omite por el momento
  }
}