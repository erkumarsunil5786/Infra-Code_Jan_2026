variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
    tags     = optional(map(string))
  }))
}
variable "stgs" {
  type = map(object({
    stg_name                 = string
    rg_name                  = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    tags                     = optional(map(string))
  }))
}
variable "pips" {
  type = map(object({
    pip_name          = string
    rg_name           = string
    location          = string
    allocation_method = string
    tags              = optional(map(string))
  }))
}
variable "vnets" {
  type = map(object({
    vnet_name     = string
    location      = string
    rg_name       = string
    address_space = list(string)
    tags          = optional(map(string))
  }))
}
variable "subnets" {
  type = map(object({
    subnet_name      = string
    rg_name          = string
    vnet_name        = string
    address_prefixes = list(string)
  }))
}
variable "databases" {
  type = map(object({
    server_name    = string
    rg_name        = string
    location       = string
    admin_login    = string
    admin_password = string
    db_name        = string
    tags           = optional(map(string))
  }))
}
# variable "vms" {
#   type = map(object({
#     vm_name                = string
#     rg_name                = string
#     nic_name               = string
#     location               = string
#     vm_size                = string
#     vm-username            = string
#     vm-password            = string
#     subnet_name            = string
#     vnet_name              = string
#     pip_name               = string
#     tags                   = optional(map(string))
#     source_image_reference = map(string)
#   }))
# }
variable "vmsss" {
  type = map(object({
    vmss_name     = string
    rg_name       = string
    location      = string
    sku           = string
    instances     = number
    vmss_username = string
    vmss_password = string
    subnet_name   = string
    vnet_name     = string

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    network_interface = object({
      name    = string
      primary = bool

      ip_configuration = object({
        name = string

      })
    })
    tags = optional(map(string))
  }))
}
variable "kvs" {
  type = map(object({
    kv_name  = string
    location = string
    rg_name  = string
    tags     = optional(map(string))
  }))
}
variable "bastionhosts" {
  type = map(object({
    bastionhost_name      = string
    location              = string
    rg_name               = string
    ip_configuration_name = string
    subnet_name           = string
    vnet_name             = string
    pip_name              = string
  }))
}
variable "logworkspaces" {
  type = map(object({
    workspace_name    = string
    location          = string
    rg_name           = string
    sku               = string
    retention_in_days = number
    tags              = optional(map(string))
  }))
}
variable "app_gateways" {
  description = "Map of Application Gateways configuration"
  type = map(object({
    app_gateway_name = string
    rg_name          = string
    location         = string
    capacity         = number
    frontend_port    = number
    backend_port     = number
    subnet_name      = string
    vnet_name        = string
    pip_name         = string
  }))
}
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
