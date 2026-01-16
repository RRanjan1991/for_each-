
variable "myVnet" {
  description = "Virtual Network configuration"
  type = map(object({

    # Basic
    name_vnet     = string
    location      = string
    rg_name       = string

    # Address Space
    address_space = list(string)

    # Tags
    tags = map(string)
  }))
}
