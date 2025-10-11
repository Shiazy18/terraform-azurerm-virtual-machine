data azurerm_subnet "nic-subnet" {
    virtual_network_name =  var.virtual_network_name
    resource_group_name = var.vnet_rg_name
    name = var.subnet_name
}