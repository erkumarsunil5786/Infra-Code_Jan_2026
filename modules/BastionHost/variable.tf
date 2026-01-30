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
