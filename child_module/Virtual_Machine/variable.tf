
variable "myrg" {
  description = "Virtual Machine configuration"
  type = map(object({

    # Basic
    name_vm   = string
    location  = string
    rg_name   = string
    vm_size   = string

    # NIC
    network_interface_ids = list(string)

    # OS Disk
    os_disk_name                 = string
    os_disk_caching              = string
    os_disk_create_option        = string
    os_disk_managed_disk_type    = string

    # Image
    image_publisher = string
    image_offer     = string
    image_sku       = string
    image_version   = string

    # OS Profile
    computer_name  = string
    admin_username = string
    admin_password = string

    # Linux config
    disable_password_authentication = bool

    # Tags
    tags = map(string)
  }))
}
