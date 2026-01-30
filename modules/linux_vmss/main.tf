resource "azurerm_linux_virtual_machine_scale_set" "vmss" {
  for_each            = var.vmsss
  name                = each.value.vmss_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  sku                 = each.value.sku       #"Standard_F2"
  instances           = each.value.instances # 1
  admin_username      = each.value.vmss_username
  admin_password      = each.value.vmss_password
  disable_password_authentication = false

  source_image_reference {
    publisher = each.value.source_image_reference.publisher #"Canonical"
    offer     = each.value.source_image_reference.offer     #"0001-com-ubuntu-server-jammy"
    sku       = each.value.source_image_reference.sku       #"22_04-lts"
    version   = each.value.source_image_reference.version   #"latest"
  }

  os_disk {
    storage_account_type = "Standard_LRS"
    caching              = "ReadWrite"
  }

  network_interface {
    name    = each.value.network_interface.name
    primary = each.value.network_interface.primary #true

    ip_configuration {
      name      = each.value.network_interface.ip_configuration.name #"internal"
      primary   = true
      subnet_id = data.azurerm_subnet.subnet[each.key].id
      application_gateway_backend_address_pool_ids = [data.azurerm_application_gateway.appgw.backend_address_pool[0].id]
    }
  }
  tags = each.value.tags
}
