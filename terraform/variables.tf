variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "myapp-rg"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
}

variable "project_name" {
  description = "Project name used as prefix for resources"
  type        = string
  default     = "myapp"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}
