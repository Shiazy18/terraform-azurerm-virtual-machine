variable "vm_name" {
  description = "Name of your virtual machine"
  type        = string
  validation {
    condition     = can(regex("-vm$", var.vm_name))
    error_message = "VM name should end with -vm only"
  }
}

variable "resource_group_name" {
  description = "Resource group name where the resources will be created"
  type        = string
  validation {
    condition     = can(regex("-rg$", var.resource_group_name))
    error_message = "Resource Group name should end with -rg only"
  }
}

variable "location" {
  description = "Region where the resources will be created"
  type        = string
  validation {
    condition     = contains(["centralindia", "eastus", "centralus"], var.location)
    error_message = "Region must be centralindia, eastus or centralus only"
  }
}

variable "private_ip_address_allocation" {
  description = "Whether Static or Dynamic"
  type        = string
  default = "Dynamic"
  validation {
    condition     = contains(["Static", "Dynamic"], var.private_ip_address_allocation)
    error_message = "Enter either Static or Dynamic"
  }
}

variable "private_ip_address" {
  description = "Private IP address (required if allocation is Static)"
  type        = string
  default     = null
}


variable "tags" {
  description = "A map of tags to apply to resources. Optional and user-defined."
  type        = map(string)
  default     = {}
}


variable "vm_size" {
  type        = string
  description = "The size of the virtual machine."
  default = "Standard_D2s_v3"

  validation {
    condition     = contains(["Standard_B1s", "Standard_B2s", "Standard_D2s_v3", "Standard_E2s_v3"], var.vm_size)
    error_message = "Invalid VM size. Allowed values are: Standard_B1s, Standard_B2s, Standard_D2s_v3, Standard_E2s_v3."
  }
}
variable "admin_password" {

}

variable "computer_name" {
  description = "Specifies the Hostname which should be used for this Virtual Machine"
  type        = string
  default = "null"

}

variable "storage_account_type" {
  description = "The Type of Storage Account which should back this the Internal OS Disk."
  type        = string
  default = "Standard_LRS"

  validation {
    condition     = contains(["Standard_LRS", "StandardSSD_LRS", "Premium_LRS", "StandardSSD_ZRS", "Premium_ZRS"], var.storage_account_type)
    error_message = "Possible values are Standard_LRS, StandardSSD_LRS, Premium_LRS, StandardSSD_ZRS and Premium_ZRS. Changing this forces a new resource to be created."
  }
}

variable "virtual_network_name" {
  
}

variable "vnet_rg_name" {
  
}

variable "subnet_name" {
  
}