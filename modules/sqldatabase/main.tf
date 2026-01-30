resource "azurerm_mssql_server" "mssql_server" {
  for_each                     = var.databases
  name                         = each.value.server_name
  resource_group_name          = each.value.rg_name
  location                     = each.value.location
  version                      = "12.0"
  administrator_login          = each.value.admin_login
  administrator_login_password = each.value.admin_password
}

resource "azurerm_mssql_database" "mssql_db" {
  for_each     = var.databases
  name         = each.value.db_name
  server_id    = azurerm_mssql_server.mssql_server[each.key].id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = 2
  sku_name     = "S0"
  enclave_type = "VBS"
  tags         = each.value.tags
}
