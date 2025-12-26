resource "azurerm_kubernetes_cluster" "AKS" {
  for_each            = var.aks
  name                = each.value.aks_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  dns_prefix          = each.value.dns_prefix
  
  default_node_pool {
    name       = each.value.default_node_pool.name
    node_count = each.value.default_node_pool.node_count
    vm_size    = each.value.default_node_pool.vm_size





  }
  identity {
    type = "SystemAssigned"
  }
}
resource "azurerm_role_assignment" "aks_role_assignment" {
  depends_on = [ azurerm_kubernetes_cluster.AKS ]
  for_each     = var.aks
  principal_id = azurerm_kubernetes_cluster.AKS[each.key].kubelet_identity[0].object_id ### Kisko role milega?AKS ka kubelet identity
  ### AKS nodes ki Managed Identity Ye identity ACR se images pull karti hai
  role_definition_name = "AcrPull"                                     ### Kaunsa role?AcrPull Sirf Docker images pull kar sakta hai
  scope                = data.azurerm_container_registry.acr[each.key].id ## kis resource pe role lagega


}
