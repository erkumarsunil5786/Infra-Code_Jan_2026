variable "vms" {
  type = map(object({
    vm_name                = string
    rg_name                = string
    nic_name               = string
    location               = string
    vm_size                = string
    vm-username            = string
    vm-password            = string
    subnet_name            = string
    vnet_name              = string
    pip_name               = string
    tags                   = optional(map(string))
    source_image_reference = map(string)
  }))
}
