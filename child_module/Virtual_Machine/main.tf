
resource "azurerm_Linux_virtual_machine" "local-vm" {
  for_each = var.myrg

  name                  = each.value.name_vm
  location              = each.value.location
  resource_group_name   = each.value.rg_name
  network_interface_ids = each.value.network_interface_ids
  vm_size               = each.value.vm_size

  storage_os_disk {
    name              = each.value.os_disk_name
    caching           = each.value.os_disk_caching
    create_option     = each.value.os_disk_create_option
    managed_disk_type = each.value.os_disk_managed_disk_type
  }

  storage_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }

  os_profile {
    computer_name  = each.value.computer_name
    admin_username = each.value.admin_username
    admin_password = each.value.admin_password
  }

  os_profile_linux_config {
    disable_password_authentication = each.value.disable_password_authentication
  }

  tags = each.value.tags
  
}