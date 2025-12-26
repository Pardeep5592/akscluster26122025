data "azurerm_container_registry" "acr" {
  for_each            = var.aks
  name                = each.value.acr_name
  resource_group_name = each.value.resource_group_name


}
