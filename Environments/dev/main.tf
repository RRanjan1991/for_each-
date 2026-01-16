

# =========================
# Resource Group
# =========================
resource "azurerm_resource_group" "local-rg" {
  for_each = var.rg

  name     = each.value.rg_name
  location = each.value.location
  tags     = each.value.tags
}

# =========================
# Virtual Network
# =========================
resource "azurerm_virtual_network" "local-vnet" {
  for_each = var.vnets

  name                = each.value.vnet_name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.local-rg[each.value.rg_name].name
  address_space       = each.value.address_space
  tags                = each.value.tags
}

# =========================
# Subnets
# =========================
resource "azurerm_subnet" "fsubnet" {
  for_each = var.subnets

  name                 = each.value.frontend_subnet_name
  resource_group_name  = each.value.rg_name
  virtual_network_name = azurerm_virtual_network.local-vnet[each.value.vnet_key].name
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_subnet" "bsubnet" {
  for_each = var.subnets

  name                 = each.value.backend_subnet_name
  resource_group_name  = each.value.rg_name
  virtual_network_name = azurerm_virtual_network.local-vnet[each.value.vnet_key].name
  address_prefixes     = each.value.address_prefixes
}

# =========================
# Public IPs
# =========================
resource "azurerm_public_ip" "frontend-pip" {
  for_each = var.public_ips

  name                = each.value.public_ip_name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.local-rg[each.value.rg_name].name
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
  tags                = each.value.tags
}

resource "azurerm_public_ip" "backend-pip" {
  for_each = var.public_ips

  name                = each.value.public_ip_name
  location            = each.value.location
  resource_group_name = azurerm_resource_group.local-rg[each.value.rg_name].name
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
  tags                = each.value.tags
}

# =========================
# Network Interface
# =========================
resource "azurerm_network_interface" "local-nic" {
  for_each = var.vms

  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = each.value.ip_configuration_name
    subnet_id                     = azurerm_subnet.bsubnet[each.value.subnet_key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
    public_ip_address_id           = azurerm_public_ip.frontend-pip[each.value.nic_key].id
  }
}

# =========================
# Linux Virtual Machines
# =========================
resource "azurerm_linux_virtual_machine" "local-vm" {
  for_each              = var.vms
  name                  = each.value.frontendvm_name
  location              = each.value.location
  resource_group_name   = each.value.rg_name
  network_interface_ids = [azurerm_network_interface.local-nic[each.value.nic_key].id]
  size                  = each.value.frontend_vm_size
  admin_username        = each.value.frontendadmin_username
  admin_password        = each.value.frontend_admin_password
  os_disk {
    name = each.value.os_disk_name
    disk_size_gb = each.value.os_disk_size_gb 
    caching = "ReadWrite"
  }
  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}

resource "azurerm_linux_virtual_machine" "local-backend-vm" {
  for_each              = var.vms
  name                  = each.value.backend_vm_name
  location              = each.value.location
  resource_group_name   = each.value.rg_name
  network_interface_ids = [azurerm_network_interface.local-nic[each.value.nic_key].id]
  size                  = each.value.backend_vm_size
  admin_username        = each.value.backend_admin_username
  admin_password        = each.value.backend_admin_password
  os_disk {
    name = each.value.os_disk_name
    disk_size_gb = each.value.os_disk_size_gb
    caching = "ReadWrite"
  }
  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}

