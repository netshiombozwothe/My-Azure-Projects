terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0.02"
    }
  }
  required_version = ">= 1.0.0"
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "testing-rg"
  location = "southafricanorth"

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_resource_group" "rg1" {
  name     = "rg1"
  location = "southafricanorth"
}

resource "azurerm_virtual_network" "vnet1" {
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location

  name          = "vnet1"
  address_space = ["10.0.0.0/24"]
}

resource "azurerm_subnet" "subnet1" {
  resource_group_name = azurerm_resource_group.rg1.name

  virtual_network_name = azurerm_virtual_network.vnet1.name

  name             = "subnet1"
  address_prefixes = ["10.0.0.0/26"]
}
resource "azurerm_subnet" "subnet2" {
  resource_group_name = azurerm_resource_group.rg1.name

  virtual_network_name = azurerm_virtual_network.vnet1.name

  name             = "subnet2"
  address_prefixes = ["10.0.0.128/26"]

}
resource "azurerm_network_security_group" "nsg1" {
  name                = "nsg1"
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location
}
resource "azurerm_subnet_network_security_group_association" "subnet1_nsg" {
  subnet_id                 = azurerm_subnet.subnet1.id
  network_security_group_id = azurerm_network_security_group.nsg1.id
}

resource "azurerm_network_security_group" "nsg2" {
  name                = "nsg2"
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location
}
resource "azurerm_network_interface_security_group_association" "nic2_nsg" {
  network_interface_id      = azurerm_network_interface.nic2.id
  network_security_group_id = azurerm_network_security_group.nsg2.id
}

resource "azurerm_network_interface" "nic1" {
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location

  name = "nic1"

  ip_configuration {
    name                          = "private_ip1"
    subnet_id                     = azurerm_subnet.subnet1.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.0.40"
  }

}
resource "azurerm_network_interface" "nic2" {
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location

  name = "nic2"

  ip_configuration {
    name                          = "private-ip2"
    subnet_id                     = azurerm_subnet.subnet2.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.0.140"
  }
}
resource "azurerm_windows_virtual_machine" "vm1" {
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location

  name = "vm1"
  size = "Standard_DS1_v2"

  admin_username = "azureuser"
  admin_password = var.admin_password

  network_interface_ids = [azurerm_network_interface.nic1.id]

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter"
    version   = "latest"

  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }



}
resource "azurerm_windows_virtual_machine" "vm2" {
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location

  name = "vm2"
  size = "Standard_DS1_v2"

  network_interface_ids = [azurerm_network_interface.nic2.id]

  admin_username = "azureuser"
  admin_password = var.admin_password

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter"
    version   = "latest"
  }
}

variable "admin_password" {
  type      = string
  sensitive = true
}