# Configuración del proveedor Azure
provider "azurerm" {
  features {}
  subscription_id = "69e6da94-5b24-43e2-bc87-34c111adbee5"
}

variable "rg_nombre" {
  type    = string
#  default = "GrupoRecursos"                #Se comenta la linea para que al aplicar Terraform Plan no lo tome por defecto.
}

locals {
  group_name = "luisb${var.rg_nombre}"
}

resource "azurerm_resource_group" "rg" {
  name     = local.group_name
  location = "mexicocentral"
}