resource "azurerm_virtual_network" "vnet" {
  name = "${var.name}-vnet"
  resource_group_name = var.resource_group_name
  location = var.location
  address_space = [var.vnet_address_space]
  tags = var.tags
}
resource "azurerm_subnet" "snet" {
    name = "${var.name}-subnet"
    resource_group_name = var.resource_group_name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes = [var.subnet_address_prefix]
}