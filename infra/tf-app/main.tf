resource "azurerm_resource_group" "app" {
  name     = "sidh0109-a12-rg"
  location = "canadacentral"
}

resource "azurerm_virtual_network" "app" {
  name                = "sidh0109-a12-vnet"
  location            = azurerm_resource_group.app.location
  resource_group_name = azurerm_resource_group.app.name
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "app" {
  name                 = "app-subnet"
  resource_group_name  = azurerm_resource_group.app.name
  virtual_network_name = azurerm_virtual_network.app.name
  address_prefixes     = ["10.0.1.0/24"]
}
