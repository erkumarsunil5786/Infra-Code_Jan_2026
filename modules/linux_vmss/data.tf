data "azurerm_subnet" "subnet" {
  for_each             = var.vmsss
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}
data "azurerm_application_gateway" "appgw" {
  name                = "myappgw-one"
  resource_group_name = "dev-todoapp-rg"
}