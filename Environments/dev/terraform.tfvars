

#    rg2 = {
#      name     = "rg-prod"
#      location = "Central India"
#      stags = {
#        env = "prod"
#      }
#    }
#  }

rg = {
  dev = {
    rg_name  = "dev-rg"
    location = "eastus"
    tags = {
      env  = "dev"
      team = "devops"
    }
  }
}

vnets = {
  dev = {
    vnet_name     = "dev-vnet"
    location      = "eastus"
    rg_name       = "dev-rg"
    address_space = ["10.0.0.0/16"]
    tags = {
      env = "dev"
    }
  }
}

subnets = {
  dev = {
    rg_name                   = "dev-rg"
    frontend_subnet_name      = "frontend-subnet"
    backend_subnet_name       = "backend-subnet"
    address_prefixes          = ["10.0.1.0/24"]
    delegation_name           = "delegation"
    service_delegation_name   = "Microsoft.Web/serverFarms"
    service_delegation_actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    tags = { env = "dev" }
    vnet_key = "dev"
  }
}

public_ips = {
  dev = {
    public_ip_name    = "dev-public-ip"
    location          = "eastus"
    rg_name           = "dev-rg"
    allocation_method = "Static"
    sku               = "Standard"
    tags = { env = "dev" }
  }
}

vms = {
  dev = {
    rg_name  = "dev-rg"
    location = "eastus"

    nic_name                      = "dev-nic"
    nic_key                       = "dev"
    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"

    frontendvm_name         = "frontend-vm"
    frontend_vm_size        = "Standard_B2s"
    frontendadmin_username  = "Rajeev"
    frontend_admin_password = "Rajeev@123"

    backend_vm_name        = "backend-vm"
    backend_vm_size        = "Standard_B2s"
    backend_admin_username = "Ranjan"
    backend_admin_password = "Ranjan@123"

    os_disk_name = "dev-osdisk"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"

    subnet_key = "dev"
  }
}
