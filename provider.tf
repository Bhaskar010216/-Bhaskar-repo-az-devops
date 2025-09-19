terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "3.110.0"
    }
  }
}

provider "azurerm" {
  features {}
}

terraform {
  backend "azurerm" {
    resource_group_name  = "storage-bhaskar"
    storage_account_name = "devbhaskar"
    container_name       = "container1"
    key                  = "ranchi-storage.tfstate"
  }
}

