resource "random_password" "password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

module "new-vm" {
    source = "../.."
    subnet_name = "tf-test-vm-subnet"
    vnet_rg_name = "tf-test-network-rg"
    virtual_network_name = "tf-test-vnet"
    location = "eastus"
    resource_group_name = "tf-test-compute-rg"
    vm_name = "tf-test-vm"
    admin_password = random_password.password.result  
}