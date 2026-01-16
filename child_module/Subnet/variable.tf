
variable "subnet_id" {
  description = "The ID of the subnet where the NIC will be deployed"
  type        = string
}   
variable "subnet_name" {
  description = "The name of the subnet where the NIC will be deployed"
  type        = string
}
variable "virtual_network_name" {
  description = "The name of the virtual network where the subnet is located"
  type        = string
}
variable "resource_group_name" {
  description = "The name of the resource group where the virtual network is located"
  type        = string
}
variable "myrg" {
  description = "Map of subnets to be created"
  type = map(object({
    name_subnet                 = string
    rg_name                     = string
    virtual_network_name        = string
    address_prefixes            = list(string)
    delegation_name             = string
    service_delegation_name     = string
    service_delegation_actions  = list(string)
    tags                        = map(string)
  }))
}
        
