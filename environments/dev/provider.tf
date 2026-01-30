terraform {
  # required_version =  "1.13"
  backend "azurerm" {
    storage_account_name = "sunilstg20259090"
    container_name       = "mycontainer"
    key                  = "dev.terraform.tfstate"
    resource_group_name  = "sunil_rg"

  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "cef3b1fa-2c9d-4212-843c-0107fc35ca77"
}