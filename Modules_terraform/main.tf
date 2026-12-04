module "resource_group" {
  source = "./modules/resource-group"
  resource_group_name = var.resource_group_name
  location = var.location
}
module "storage_account" {
  source = "./modules/storage-account"
  resource_group_name = module.resource_group.resource_group_name
  location = var.location
  storage_account_name = var.storage_account_name
}
module "virtual_machine" {
  source = "./modules/virtual-machines"
  resource_group_name = module.resource_group.resource_group_name
  location = var.location
  vm_name = var.vm_name
  admin_username = var.admin_username
  admin_password = var.admin_password
}