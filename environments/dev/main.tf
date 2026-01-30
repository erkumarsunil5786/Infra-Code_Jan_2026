module "resource_group" {
  source = "../../modules/resource_group"
  rgs    = var.rgs
}
module "storage_account" {
  source     = "../../modules/storage_account"
  depends_on = [module.resource_group]
  stgs       = var.stgs
}
module "public_ip" {
  source     = "../../modules/public_ip"
  depends_on = [module.resource_group]
  pips       = var.pips
}
module "virtual_network" {
  source     = "../../modules/vnet"
  depends_on = [module.resource_group]
  vnets      = var.vnets
}
module "subnet" {
  source     = "../../modules/subnet"
  depends_on = [module.virtual_network]
  subnets    = var.subnets
}
module "database" {
  source     = "../../modules/sqldatabase"
  depends_on = [module.resource_group]
  databases  = var.databases
}

# module "virtual_machine" {
#   source     = "../../modules/virtual_machine"
#   depends_on = [module.public_ip, module.virtual_network, module.subnet]
#   vms        = var.vms
# }

module "vmss" {
  source     = "../../modules/linux_vmss"
  depends_on = [module.virtual_network, module.subnet]
  vmsss      = var.vmsss
}
module "keyvalut" {
  source     = "../../modules/keyvault"
  depends_on = [module.resource_group]
  kvs        = var.kvs
}
module "bastion_host" {
  source       = "../../modules/BastionHost"
  depends_on   = [module.subnet, module.public_ip]
  bastionhosts = var.bastionhosts
}

module "log_analytic_workspace" {
  source        = "../../modules/Log_Analytic-Workspace"
  depends_on    = [module.resource_group]
  logworkspaces = var.logworkspaces
}
module "application_gateway" {
  source       = "../../modules/application_gateway"
  depends_on   = [module.public_ip, module.subnet, module.resource_group]
  app_gateways = var.app_gateways
}
module "network_security_group" {
  source     = "../../modules/network_security_group"
  depends_on = [module.resource_group]
  nsgs       = var.nsgs
}
