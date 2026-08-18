resource "azurerm_resource_group" "rgs" {
  for_each = var.keshav_rg
  name     = each.value.name
  location = each.value.location
}


