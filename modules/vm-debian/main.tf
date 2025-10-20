terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.63.0"
    }
  }
}

resource "proxmox_virtual_environment_vm" "vm" {
  name        = var.name
  node_name = var.node
  vm_id        = var.vmid
  tags = var.tags
  
  clone {
    vm_id = var.template_id
  }

  cpu {
    cores = var.cores
  }

  memory {
    dedicated = var.memory
  }
  
  network_device {
    bridge = var.network_bridge
  }
  
  disk {
    datastore_id = var.datastore
    interface    = "scsi0"
    size         = var.disk_size
  }
  
  initialization {
    user_account {
      username = var.ci_user
      password = var.ci_password
    }
  }
  
}