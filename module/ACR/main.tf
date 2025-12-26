resource "azurerm_container_registry" "acr" {
  for_each            = var.acrs
  name                = each.value.acr_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  sku                 = each.value.sku
  admin_enabled       = each.value.admin_enabled
  dynamic "georeplications" {
    for_each = each.value.georeplications1
    content {
      zone_redundancy_enabled = georeplications.value.zone_redundancy_enabled
      location                = georeplications.value.location
    }
  }
}
