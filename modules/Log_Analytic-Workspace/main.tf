resource "azurerm_log_analytics_workspace" "law" {
  for_each            = var.logworkspaces
  name                = each.value.workspace_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  sku                 = each.value.sku               #"PerGB2018"
  retention_in_days   = each.value.retention_in_days #30
  tags                = each.value.tags
}
