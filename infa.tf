terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.39.0"
    }
  }
  backend "azurerm" {
    resource_group_name   = "tfstate"
    storage_account_name  = "ausvic"
    container_name        = "tfstate"
    key                   = "abcstate"
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "abd" {
  name     = "azd"
  location = "West Europe"
}