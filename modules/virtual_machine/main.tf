# resource "azurerm_network_interface" "nic" {
#   for_each = var.vms
#   name                = each.value.nic_name
#   location            = each.value.location
#   resource_group_name = each.value.rg_name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = data.azurerm_subnet.subnet[each.key].id
#     private_ip_address_allocation = "Dynamic"
#     public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
#   }
# }

# resource "azurerm_linux_virtual_machine" "example" {
#     for_each = var.vms
#   name                = each.value.vm_name
#   resource_group_name = each.value.rg_name
#   location            = each.value.location
#   size                = each.value.vm_size #"Standard_F2"
#   admin_username      = each.value.vm-username
#   admin_password = each.value.vm-password
#   disable_password_authentication = false
#   tags = each.value.tags
#   network_interface_ids = [
#     azurerm_network_interface.nic[each.key].id,
#   ]
#   # custom_data = base64encode(file("${path.module}/nginx.sh"))
#   custom_data = base64encode(file("${path.module}/script.sh"))
#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher =  each.value.source_image_reference.publisher              # "Canonical"
#     offer     = each.value.source_image_reference.offer #"0001-com-ubuntu-server-jammy"
#     sku       = each.value.source_image_reference.sku #"22_04-lts"
#     version   = each.value.source_image_reference.version #"latest"
#   }
# }