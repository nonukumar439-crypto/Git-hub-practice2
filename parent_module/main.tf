module "keshav_rg" {
  source          = "../child_module/azurerm_resource_group"
  resource_groups = var.keshav_rg
}

module "vnet" {
  depends_on       = [module.keshav_rg]
  source           = "../child_module/azurerm_virtual_network"
  virtual_networks = var.vnet
  
}

module "azurerm_subnet" {
  depends_on = [module.virtual_network]
  source     = "../child_module/azurerm_subnet"
  subnets    = var.azurerm_subnet
}

module "all_public_ips" {
  depends_on = [module.rg]
  source     = "../child_module/azurerm_public_ip"
  public_ips = var.all_public_ips
}

module "my_network_interfaces" {
  depends_on         = [all_public_ips, module.azurerm_subnet]
  source             = "../child_module/azurerm_virtual_network"
  network_interfaces = var.my_network_interfaces
}

module "virtual_machines" {
  depends_on       = [module.my_network_interfaces]
  source           = "../child_module/azurerm_linux_virtual_machine"
  virtual_machines = var.virtual_machines
}