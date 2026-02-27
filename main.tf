terraform {
  required_version = ">=1.3.0"
  required_providers {
    azurerm = {
      "source" = "hashicorp/azurerm"
      version  = "3.43.0"
    }
  }
  cloud {

    organization = "TerraformCI123"

    workspaces {
      name = "TerraformCI"
    }
  }
}

provider "azurerm" {
  features {}

  # authentication details can also come from environment variables (ARM_CLIENT_ID,
  # ARM_TENANT_ID, ARM_SUBSCRIPTION_ID) but we explicitly pass the client secret
  # using the variable declared below.
  client_id       = var.ARM_CLIENT_ID
  tenant_id       = var.ARM_TENANT_ID
  subscription_id = var.ARM_SUBSCRIPTION_ID
  client_secret   = var.ARM_CLIENT_SECRET

}

resource "random_string" "uniquestring" {
  length  = 20
  special = false
  upper   = false
}

resource "azurerm_resource_group" "rg" {
  name     = "811-47d10baf-provide-continuous-delivery-with-gith"
  location = "southcentralus"
}

resource "azurerm_storage_account" "storageaccount" {
  name                     = "stg${random_string.uniquestring.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

variable "ARM_CLIENT_ID" {
  description = "Client ID for the Azure service principal"
  type        = string
}

variable "ARM_TENANT_ID" {
  description = "Tenant ID for the Azure service principal"
  type        = string
}

variable "ARM_SUBSCRIPTION_ID" {
  description = "Subscription ID for the Azure service principal"
  type        = string
}

variable "ARM_CLIENT_SECRET" {
  description = "Azure service‑principal client secret"
  type        = string
  sensitive   = true # optional, hides it in output
}
