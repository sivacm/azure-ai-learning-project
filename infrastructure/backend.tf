terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-ai"
    storage_account_name = "sttfstate1798106822"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}
