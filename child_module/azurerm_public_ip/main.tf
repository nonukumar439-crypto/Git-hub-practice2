resource "azurerm_public_ip" "pips" {
  for_each            = var.all_public_ips
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = each.value.allocation_method
}