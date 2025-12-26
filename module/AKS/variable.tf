variable "aks" {
  type = map(object({
    aks_name            = string
    location            = string
    resource_group_name = string
    dns_prefix          = string
    acr_name            = string
    default_node_pool = object({
      name       = string
      node_count = number
      vm_size    = string
    })
  }))

}

