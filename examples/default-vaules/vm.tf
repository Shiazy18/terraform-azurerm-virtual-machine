resource "random_password" "password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

module "new-vm" {
  source               = "../.."
  subnet_name          = "tf-test-vnet"
  vnet_rg_name         = "tf-test-rg"
  virtual_network_name = "tf-test-vnet"
  location             = "centralindia"
  resource_group_name  = "tf-test-rg"
  vm_name              = "tf-test-vm"
  admin_password       = random_password.password.result
}