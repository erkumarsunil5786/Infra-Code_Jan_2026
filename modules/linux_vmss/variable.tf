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
