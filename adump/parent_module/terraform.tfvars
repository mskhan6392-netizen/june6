resource_groups = {

  rg1 = {
    name     = "rg-tinku"
    location = "eastus"
  }

}

virtual_networks = {

  vnet1 = {
    name                = "vnet-tinku"
    location            = "eastus"
    resource_group_name = "rg-tinku"
    address_space       = ["10.0.0.0/16"]
  }

}