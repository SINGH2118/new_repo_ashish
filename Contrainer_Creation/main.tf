


resource "azurerm_resource_group" "rg" {
    name = var.rgs1
    location = "central India"
}

resource "azurerm_resource_group" "rg1" {
    name = var.rgs2
    location = "central India"
}
resource "azurerm_storage_account" "storage" {
    depends_on = [azurerm_resource_group.rg]
    name = var.stg2
    resource_group_name = var.rgs1
    location = "central India"
    account_tier = "Standard"
    account_replication_type = "LRS"
}

resource "azurerm_storage_container" "blob" {
  name                  = "ashish-blob-container344"
  storage_account_id    = azurerm_storage_account.storage.id
  container_access_type = "private"
}