rgs = {
  "rg1" = {
    rg_name  = "todorg1"
    location = "central india"

  }
}

vnets = {
  vnet1 = {

    vnet_name           = "todovnet2"
    location            = "central india"
    resource_group_name = "todorg1"
    address_space       = ["10.0.0.0/16"]
    subnets = {
      subnet1 = {
        subnet_name      = "todosubnet2"
        address_prefixes = ["10.0.1.0/24"]

      }
      subnet2 = {
        subnet_name      = "todosubnet3"
        address_prefixes = ["10.0.2.0/24"]

      }
    }
  }
}

acrs = {
  acr2 = {
    acr_name            = "todoacr2"
    location            = "central india"
    resource_group_name = "todorg1"
    admin_enabled       = true
    sku                 = "Premium"
    georeplications1 = {
      geo1 = {
        zone_redundancy_enabled = "true"
        location                = "east us"

      }
      geo2 = {
        zone_redundancy_enabled = "false"
        location                = "west us"

      }
    }

  }
}


aks = {
  aks2 = {
    aks_name            = "todoaks2"
    location            = "centralindia"
    resource_group_name = "todorg1"
    dns_prefix          = "todoaks2dns"
    acr_name            = "todoacr2"
    default_node_pool = {
      name       = "nodepool1"
      node_count = 2
      vm_size    = "Standard_B2s_v2"

    }

  }
}
