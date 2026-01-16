
variable "myrg" {
  description = "Public IP configuration"
  type = map(object({

    # Basic
    name_public_ip = string
    location       = string
    rg_name        = string

    # Public IP settings
    allocation_method = string
    sku               = string

    # Tags
    tags = map(string)
  }))
}
