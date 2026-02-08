terraform {
    backend "azurerm" {
      resource_group_name = "A-rg2"
      storage_account_name = "avado"
      container_name = "file-a"
      key = "storagestate.tfstate"
    }
}