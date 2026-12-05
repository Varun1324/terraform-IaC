module "resource_group" {
  source   = "./modules/resource-group"
  name     = "${local.name_prefix}-rg"
  location = var.location
  tags     = local.tag
}
module "network" {
  source                = "./modules/network"
  name                  = local.name_prefix
  location              = module.resource_group.location
  resource_group_name   = module.resource_group.name
  vnet_address_space    = var.vnet_address_space
  subnet_address_prefix = var.subnet_address_prefix
  tags                  = local.tag
}
module "storage" {
  source                 = "./modules/storage-account"
  env                    = local.env
  resource_group_name    = module.resource_group.name
  location               = var.location
  storage_account_count  = var.storage_account_count
  storage_account_prefix = var.storage_account_prefix
  tags                   = local.tag
}