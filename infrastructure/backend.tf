terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-ai"
    storage_account_name = "REPLACE_WITH_STATE_STORAGE_NAME"
    container_name       = "tfstate"
    key                  = "enterprise-ai/dev.tfstate"
    use_azuread_auth     = true
  }
}