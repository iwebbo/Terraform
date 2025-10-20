output "master_vms" {
  description = "Information about master nodes"
  value = [
    for vm in proxmox_virtual_environment_vm.k8s_master :
    {
      id            = vm.id
      vm_id         = vm.vm_id
      name          = vm.name
      node_name     = vm.node_name
      ip_addresses  = vm.ipv4_addresses
    }
  ]
}

output "worker_vms" {
  description = "Information about worker nodes"
  value = [
    for vm in proxmox_virtual_environment_vm.k8s_worker :
    {
      id            = vm.id
      vm_id         = vm.vm_id
      name          = vm.name
      node_name     = vm.node_name
      ip_addresses  = vm.ipv4_addresses
    }
  ]
}