
resource "azurerm_network_interface" "nic" {
  for_each = var.myrg

  name                = each.value.name_nic
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }

  tags = each.value.tags
}
