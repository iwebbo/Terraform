output "id" {
  description = "Internal Terraform resource ID (Proxmox VM ID)"
  value       = proxmox_virtual_environment_vm.vm.id
}

output "vm_id" {
  description = "Proxmox VM numeric identifier"
  value       = proxmox_virtual_environment_vm.vm.vm_id
}

output "name" {
  description = "VM name"
  value       = proxmox_virtual_environment_vm.vm.name
}

output "node_name" {
  description = "Node where the VM is running"
  value       = proxmox_virtual_environment_vm.vm.node_name
}

output "ip_addresses" {
  description = "List of IPv4 addresses assigned to the VM"
  value       = proxmox_virtual_environment_vm.vm.ipv4_addresses
}

output "vm_info" {
  description = "Aggregate of useful VM info"
  value = {
    id         = proxmox_virtual_environment_vm.vm.id
    vm_id      = proxmox_virtual_environment_vm.vm.vm_id
    name       = proxmox_virtual_environment_vm.vm.name
    node_name  = proxmox_virtual_environment_vm.vm.node_name
    ip_addresses = proxmox_virtual_environment_vm.vm.ipv4_addresses
  }
}