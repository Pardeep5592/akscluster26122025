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
