variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet where VM will be connected"
  type        = string
}

variable "vm_name" {
  description = "VM name"
  type        = string
}

variable "admin_username" {
  description = "Admin user"
  type        = string
}

variable "public_key_path" {
  description = "Public key path"
  type        = string
}
