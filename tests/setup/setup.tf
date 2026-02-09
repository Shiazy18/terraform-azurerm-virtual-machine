terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~>3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "vnet" {
  source               = "Shiazy18/vnet/azurerm"
  resource_group_name  = "tf-vm-test-rg"
  location             = "East US"
  address_space        = ["10.0.10.0/28"]
  virtual_network_name = "tf-vm-test-vnet"
}