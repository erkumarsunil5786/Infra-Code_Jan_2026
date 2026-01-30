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
