data "terraform_remote_state" "networking" {
  backend = "azurerm"

  config = {

    resource_group_name  = "rg-tfstate"
    storage_account_name = "sttfstateesau12345"
    container_name       = "tfstate"

    key = "terraform-networking-module-17.tfstate"
  }
}
data "terraform_remote_state" "keyvault" {
  backend = "azurerm"

  config = {

    resource_group_name  = "rg-tfstate"
    storage_account_name = "sttfstateesau12345"
    container_name       = "tfstate"

    key = "terraform-avd-keyvault-27.tfstate"
  }
}

#retrieves information about the currently authenticated Azure identity
data "azurerm_client_config" "current" {}
