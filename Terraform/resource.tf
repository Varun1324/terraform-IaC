resource "azurerm_resource_group"  "amexrg" {
  name = var.rgname
  location = var.location
}
resource "azurerm_service_plan" "amexasp" {
  name = var.asp
  location = azurerm_resource_group.amexrg.location
  resource_group_name = azurerm_resource_group.amexrg.name
  os_type = "Windows"
  sku_name = "B1"
}
resource "azurerm_windows_web_app" "amexwebapp" {
  name = var.webapp
  location = azurerm_resource_group.amexrg.location
  resource_group_name = azurerm_resource_group.amexrg.name
  service_plan_id = azurerm_service_plan.amexasp.id
  site_config {
    
  }
}