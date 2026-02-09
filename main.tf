data "azurerm_resource_group" "resource_group" {
    name = var.infra.resource_group_name
    location = var.infra.location
}

resource "azurerm_storage_account" "storage_account" {
    name = var.infra.storage_account_name
    location = data.azurerm_resource_group.resource_group.location
    resource_group_name = data.azurerm_resource_group.resource_group.name
    account_tier = var.infra.account_tier
    account_replication_type = var.infra.account_replication_type

    tags = {
        environment = var.infra.environment
    }
}