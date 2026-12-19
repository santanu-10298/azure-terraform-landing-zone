terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-platform-centralindia-01"
    storage_account_name = "<YOUR_TFSTATE_STORAGE_ACCOUNT>"
    container_name       = "tfstate"
    key                  = "dev.tfstate"
    use_oidc             = true
  }
}
