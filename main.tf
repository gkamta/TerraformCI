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
 // skip_provider_registration = true
  client_secret = var.ARM_CLIENT_SECRET
  subscription_id = var.ARM_SUBSCRIPTION_ID
  tenant_id = var.ARM_TENANT_ID
  client_id = var.ARM_CLIENT_ID
}


resource "random_string" "uniquestring" {
  length           = 20
  special          = false
  upper            = false
}

resource "azurerm_resource_group" "rg" {
  name     = "811-e7662ec8-provide-continuous-delivery-with-gith"
  location = "eastus"
}

resource "azurerm_storage_account" "storageaccount" {
  name                     = "stg${random_string.uniquestring.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

variable "ARM_CLIENT_SECRET" {
  type        = string
  description = "Service principal client secret for Azure provider. Set via CLI -var or environment variable ARM_CLIENT_SECRET."
  sensitive   = true
}

variable "ARM_SUBSCRIPTION_ID" {
  type        = string
  description = "Azure subscription ID for the provider. Set via CLI -var or environment variable ARM_SUBSCRIPTION_ID."
}

variable "ARM_TENANT_ID" {
  type        = string
  description = "Azure tenant ID for the provider. Set via CLI -var or environment variable ARM_TENANT_ID."
}

variable "ARM_CLIENT_ID" {
  type        = string
  description = "Service principal client ID for Azure provider. Set via CLI -var or environment variable ARM_CLIENT_ID."
}