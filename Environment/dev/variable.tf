variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
  }))

}
variable "vnets" {
  type = map(object({
    vnet_name           = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    subnets = map(object({
      subnet_name      = string
      address_prefixes = list(string)
    }))
  }))

}

variable "acrs" {
  type = map(object({

    acr_name            = string
    location            = string
    resource_group_name = string
    admin_enabled       = bool
    sku                 = string
    georeplications1 = map(object({
      zone_redundancy_enabled = bool
      location        = string

    }))
  }))


}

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



