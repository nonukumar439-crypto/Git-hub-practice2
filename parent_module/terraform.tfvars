keshav_rg = {

  rg1 = {
    name     = "rg-dhondhu"
    location = "southindia"
  }
}

virtual_network  = {
  vnet1 = {
    name                = "vnet-dhondhu"
    location            = "southindia"
    resource_group_name = "rg-dhondhu"
    address_space       = ["10.0.0.0/16"]
  }
}

azurerm_subnet  = {
  frontend_snet = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg-dhondhu"
    virtual_network_name = "vnet-dhondhu"
    address_prefixes     = ["10.0.1.0/24"]
  }
  backend_snet = {
    name                 = "backend-subnet"
    resource_group_name  = "rg-dhondhu"
    virtual_network_name = "vnet-dhondhu"
    address_prefixes     = ["10.0.2.0/24"]
  }
}

all_public_ips = {
  pip1 = {
    name                = "pip1"
    location            = "southindia"
    resource_group_name = "rg-dhondhu"
    allocation_method   = "Static"
  }
}

my_network_interfaces   = {
  nic1 = {
    name                 = "dhondhu-nic-1"
    location             = "southindia"
    resource_group_name  = "rg-dhondhu"
    subnet_name          = "frontend-subnet"
    public_ip_name       = "pip1"
    virtual_network_name = "vnet-dhondhu"
  }
}

virtual_machines = {
  vm1 = {
    vm_name             = "dhondhu-frontend-vm"
    location            = "southindia"
    resource_group_name = "rg-dhondhu"
    size                = "Standard_B1s"
    admin_username      = "devopsadmin"
    admin_password      = "Dhondhu@123"
    nic_name            = "dhondhu-nic-1"
  }
}