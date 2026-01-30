resource "azurerm_bastion_host" "bastion" {
    for_each = var.bastionhosts
  name                = each.value.bastionhost_name
  location            = each.value.location
  resource_group_name =each.value.rg_name
  ip_configuration {
    name                 = each.value.ip_configuration_name                     #"configuration"
    subnet_id            = data.azurerm_subnet.subnet[each.key].id
    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }
}