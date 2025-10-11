resource "azurerm_network_interface" "vm-nic" {
  name                = "${var.vm_name}-nic"
  resource_group_name = var.resource_group_name
  location            = var.location
  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.nic-subnet.id
    private_ip_address_allocation = var.private_ip_address_allocation
    private_ip_address            = var.private_ip_address_allocation == "Static" ? var.private_ip_address != null : true
  }

  tags = var.tags

#   precondition {
#     condition     = var.private_ip_address_allocation == "Static" ? var.private_ip_address != null : true
#     error_message = "Private IP Allocation is Static, please enter Provate IP Address"
#   }


}
resource "azurerm_linux_virtual_machine" "vm" {
  name                            = var.vm_name
  location                        = var.location
  resource_group_name             = var.resource_group_name
  admin_username                  = "azureuser"
  disable_password_authentication = false
  admin_password                  = var.admin_password
  computer_name                   = var.computer_name

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.storage_account_type
  }
  size = var.vm_size
  #disk_size_gb = var.disk_size_gb
  network_interface_ids = [
    azurerm_network_interface.vm-nic.id
  ]
   source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  tags = var.tags
}