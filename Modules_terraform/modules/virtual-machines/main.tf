resource "azurerm_virtual_network" "vnet" {
  name = "${var.vm_name}-vnet"
  resource_group_name = var.resource_group_name
  location = var.location
  address_space = [ "10.0.0.0/16" ]
}
resource "azurerm_subnet" "snet" {
  name = "${var.vm_name}-subnet"
  resource_group_name = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = [ "10.0.1.0/24" ]
}
resource "azurerm_public_ip" "pip" {
  name = "${var.vm_name}-pip"
  resource_group_name = var.resource_group_name
  location = var.location
  allocation_method = "Static"
}
resource "azurerm_network_interface" "nic" {
  name = "${var.vm_name}-nic"
  location = var.location
  resource_group_name = var.resource_group_name
  ip_configuration {
    name = "internal"
    subnet_id = azurerm_subnet.snet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.pip.id
  }
}
resource "azurerm_windows_virtual_machine" "vm" {
  name = var.vm_name
  computer_name = "windowsvm01"
  location = var.location
  resource_group_name = var.resource_group_name
  size = "Standard_D2ds_v4"
  admin_username = var.admin_username
  admin_password = var.admin_password
  network_interface_ids = [azurerm_network_interface.nic.id]
  os_disk {
    caching = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2025-Datacenter"
    version   = "latest"
  }
}