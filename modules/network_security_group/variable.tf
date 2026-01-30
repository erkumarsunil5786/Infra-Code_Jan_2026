variable "nsgs" {
  type = map(object({
    nsg_name = string
    location = string
    rg_name  = string
    tags     = optional(map(string))
    security_rules = optional(map(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = optional(string)
      destination_port_range     = optional(string)
      source_address_prefix      = optional(string)
      destination_address_prefix = optional(string)
    })))
  }))
}
