module "resource_group" {
  source = "../../Child_Modules/azurerm_resource_group"
  rgs    = var.prod-rg

}

module "storage_account" {
  depends_on = [module.resource_group]
  source     = "../../Child_Modules/azurerm_storage_account"
  stg        = var.prod-stg
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../Child_Modules/azurerm_vnet"
  vnets      = var.prod-vnets
}

module "subnets" {
  depends_on = [module.virtual_network]
  source     = "../../Child_Modules/azurerm_subnet"
  subnets    = var.prod-subnets
}

module "public_ips" {
  depends_on = [module.resource_group]
  source     = "../../Child_Modules/azurerm_public_ip"
  pips       = var.prod-pips
}

module "virtual_machines" {
  depends_on = [module.subnets, module.public_ips]
  source     = "../../Child_Modules/azurerm_virtual_machine"
  vms        = var.prod-vms
}
