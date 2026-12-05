terraform {
  backend "azurerm" {
    resource_group_name  = "stateRG"
    storage_account_name = "amexstoacctf412"
    container_name       = "statefile"
    key                  = "azure-workspace/terraform.tf"
  }
}