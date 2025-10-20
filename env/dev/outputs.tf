output "vm_debian_info" {
  description = "Aggregated info of the Debian VM"
  value = {
    vm_id       = module.vm-debian.vm_id
    name        = module.vm-debian.name
    node_name   = module.vm-debian.node_name
    ip_addresses = module.vm-debian.ip_addresses
  }
}