test {
    parallel = true
}

provider "azurerm" {
    features {}
}

# run tests

run "setup" {
    module {
        source = "./tests/setup"
    }
}

# test 1

run "apply_default_values" {
    command = apply
    state_key = "apply_default_values"
    variables {
        subnet_name          = "tf-test-vnet"
        vnet_rg_name         = "tf-vm-test-rg"
        virtual_network_name = "tf-vm-test-vnet"
        location             = "eastus"
        resource_group_name  = "tf-vm-test-rg"
        vm_name              = "tf-test-vm"
        admin_password       = "P@ssw0rd1234!"
    }
}