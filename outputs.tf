output "resource_group_name" {
  value = module.resource_group.name
}

output "vm_public_ip" {
  value = module.compute.public_ip_address
}

output "vm_id" {
  value = module.compute.vm_id
}
