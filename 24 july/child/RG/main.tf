variable "resource_groups" {}

resource "azurerm_resource_group" "noida1" {
  for_each = var.resource_groups
  name     = each.value.name
  location = each.value.location
}