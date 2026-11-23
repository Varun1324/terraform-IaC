terraform{
    required_version = ">1.12"
    required_providers {
      azurerm = {
        version = ">5.0"
        source = "hashicorp/azurerm"
      }
    }
    backend "azurerm" {
      
    }
}
provider "azurerm" {
  features {
    
  }
}