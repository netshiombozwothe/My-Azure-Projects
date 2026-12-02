# Configure the Azure provider

terraform{
    required_providers{
        azurerm{
            source = "hashicorp/azurerm"
            version = "~> 3.0.02"
        }
    required_version = ">= 1.1.0"
    }
}
provider "azurerm"{
    features{}
}

resource "azurerm_resource_group" "rg1"{
        name = "rg1"
        location = "southafricanorth"
    }
resource "azurerm_virtual_network" "vnet1"{
        name = "vnet1"
        resource_group_name = azurerm_resource_group.rg1.name
        location = azurerm_resource_group.rg1.location

        address_space = ["10.0.0.0/24"]
    }
resource "azurerm_subnet" "subnet1"{
        name = "subnet1"
        resource_group_name = azurerm_resource_group.rg1.name
        virtual_network_name = azurerm_virtual_network.vnet1.name

        address_prefixes = ["10.0.0.0/26"]
    }
resource "azurerm_subnet" "subnet2"{
        name = "subnet2"
        resource_group_name = azurerm_resource_group.rg1.name
        virtual_network_name = azurerm_virtual_network.vnet1.name

        address_prefixes = ["10.0.0.128/26"]
    }
resource "azurerm_network_security_group" "nsg1"{
        name = "nic-nsg"
        resource_group_name = azurerm_resource_group.rg1.name
        location = azurerm_resource_group.rg1.location

        subnet_id = azurerm_subnet.subnet1.id
        rule{
            source_ip =
            source_port =
            destination_ip = 
            destination_port = 
            protocol = 
        }
    }
resource "azurerm_network_security_group" "nsg2"{
        name = "subnet-nsg"
        resource_group_name = azurerm_resource_group.rg1.name
        location = azurerm_resource_group.rg1.location

        nic_id = azurerm_network_interface.nic2.id

        rule{
            source_ip =
            source_port = 
            destination_ ip
            destination_port =
            protocol = 
        }
    }
resource "azurerm_network_interface" "nic1"{
        name = "webserver1-nic"
        resource_group_name = azurerm_resource_group.rg1.name
        location = azurerm_resource_group.rg1.location

        ip_configuration{
            name = "webserver1-private-ip"
            subnet_id = azurerm_subnet.subnet1.id
            private_ip_address_allocation = "Static"
            private_ip_address = "10.0.0.10"

        }
    }
resoource "azurerm_network_interface" "nic2"{
        name = "webserver2-nic"
        resource_group_name = azurerm_resource_group.rg1.name
        location = azurerm_resource_group.rg1.location

         ip_configuration{
            name =  "webserver2-private-ip"
            subnet_id = azurerm_subnet.subnet2.id
            private_ip_address_allocation = "Static"
            private_ip_address = "10.0.0.130    "    

        }
    }

resource "azurerm_windows_virtual_machine" "vm1"{
        name = "webserver1"
        resource_group_name = azurerm_resource_group.rg1.name
        location = azurerm_resource_group.rg1.location

        size =

        admin_username = azureuser
        admin_password = Testing12345
        disable_password_authentication = false

        network_interface_ids{azurerm_network_interface.nic1.id}


    }
resource "azurerm_windows_virtual_machine" "vm2"{
        name = "webserver2"
        resource_group_name = azurerm_resource_group.rg1.name
        location = azurerm_resource_group.rg1.location

        size =

        admin_username =azureuser
        admin_password = Testing12345
        disable_password_authentication = false

        network_interface_ids{azurerm_network_interface.nic2.id}

    }
resource "azurerm_storage_account" "storage"{}
