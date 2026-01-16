
variable "myrg" {
  description = "Subnet configuration with delegation"
  type = map(object({

    # Basic
    name_subnet           = string
    rg_name               = string
    virtual_network_name  = string
    address_prefixes      = list(string)

    # Delegation
    delegation_name            = string
    service_delegation_name    = string
    service_delegation_actions = list(string)

    # Tags
    tags = map(string)
  }))
}
