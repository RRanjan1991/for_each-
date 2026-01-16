
# =========================
# Resource Group Variables
# =========================
variable "rg" {
  description = "Resource groups configuration"
  type = map(object({
    rg_name  = string
    location = string
    tags     = map(string)
  }))
}

# =========================
# VNET Variables
# =========================
variable "vnets" {
  description = "Virtual networks configuration"
  type = map(object({
    vnet_name     = string
    location      = string
    rg_name       = string
    address_space = list(string)
    tags          = map(string)
  }))
}

# =========================
# Subnet Variables (Frontend + Backend)
# =========================
variable "subnets" {
  description = "Subnets configuration"
  type = map(object({
    rg_name              = string
    frontend_subnet_name = string
    backend_subnet_name  = string
    address_prefixes     = list(string)

    delegation_name            = string
    service_delegation_name    = string
    service_delegation_actions = list(string)

    tags = map(string)
    vnet_key = string 
  }))
}

# =========================
# Public IP Variables
# =========================
variable "public_ips" {
  description = "Public IP configuration"
  type = map(object({
    public_ip_name    = string
    location          = string
    rg_name           = string
    allocation_method = string
    sku               = string
    tags              = map(string)
  }))
}

# =========================
# VM + NIC Variables
# =========================
variable "vms" {
  description = "Frontend and Backend VM configuration"
  type = map(object({
    rg_name  = string
    nic_key  = string 
    location = string

    # NIC
    nic_name                      = string
    ip_configuration_name         = string
    private_ip_address_allocation = string

    # Frontend VM
    frontendvm_name         = string
    frontend_vm_size        = string
    frontendadmin_username  = string
    frontend_admin_password = string

    # Backend VM
    backend_vm_name        = string
    backend_vm_size        = string
    backend_admin_username = string
    backend_admin_password = string

    # OS Disk
    os_disk_name = string

    # Image
    publisher = string
    offer     = string
    sku       = string
    version   = string
    subnet_key = string 
  }))
}

