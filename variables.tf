variable "resource_group_name" {
  description = "Name of the RG"
  type        = string
  default     = "rg-terraform-lab-dev"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "vnet_name" {
  description = "VNet name"
  type        = string
  default     = "vnet-terraform-lab"
}

variable "vnet_cidr" {
  description = "VNet address space"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "Subnet Nme"
  type        = string
  default     = "subnet-dev"
}

variable "subnet_prefixes" {
  description = "Subnet prefixes"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "vm_name" {
  description = "VM name"
  type        = string
  default     = "vm-dev-01"
}

variable "admin_username" {
  description = "SSH user"
  type        = string
  default     = "azureuser"
}

variable "public_key_path" {
  description = "Public key path"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
