variable "myrg" {
  description = "NIC configuration"
  type = map(object({

    # Basic
    name_nic  = string
    location  = string
    rg_name   = string

    # IP configuration
    private_ip_address_allocation = string

    # Tags
    tags = map(string)
  }))
}

# Subnet ID comes from subnet module output
variable "subnet_id" {
  description = "Subnet ID for NIC"
  type        = string
}
