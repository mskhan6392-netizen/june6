variable "public-ips" {}

resource "azurerm_public_ip" "noida4" {
    for_each = var.public-ips
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
}