variable "network-interfaces" {}

data "azurerm_subnet" "subnet" {
    for_each = var.network-interfaces
  name                 = each.value.subnet-name
  virtual_network_name = each.value.vnet-name
  resource_group_name  = each.value.rgname
}

data "azurerm_public_ip" "pip" {
    for_each = var.network-interfaces
  name                = each.value.pip-name
  resource_group_name = each.value.rgname
}

resource "azurerm_network_interface" "noida5" {
  for_each = var.network-interfaces
  name                = each.value.nic-name
  location            = each.value.location
  resource_group_name = each.value.rgname

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    public_ip_address_id          = data.azurerm_public_ip.pip[each.key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
    }
}