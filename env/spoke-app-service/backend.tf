terraform {
  backend "azurerm" {
    resource_group_name  = "key"
    storage_account_name = "010127"
    container_name       = "hub"
    key                  = "dev/spoke-app-service.tfstate"
  }
}