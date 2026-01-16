
resource "azurerm_virtual_network" "local-vnet" {
  for_each = var.myVnet

  name                = each.value.name_vnet
  location            = each.value.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space

  tags = each.value.tags
}