terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.63.0"
    }
  }
}

# --- MASTER NODES ---
resource "proxmox_virtual_environment_vm" "k8s_master" {
  count      = var.master_count
  name       = "${var.cluster_name}-master-${format("%02d", count.index + 1)}"
  node_name  = var.node
  vm_id      = var.master_vmid_start + count.index

  clone {
    vm_id = var.template_id
  }

  cpu {
    cores = var.master_cores
  }

  memory {
    dedicated = var.master_memory
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = var.master_disk
  }

  initialization {
    user_account {
      username = var.ci_user
      password = var.ci_password
    }
  }

  tags = concat(var.tags, ["k8s", "master", var.environment])
}

# --- WORKER NODES ---
resource "proxmox_virtual_environment_vm" "k8s_worker" {
  count      = var.worker_count
  name       = "${var.cluster_name}-worker-${format("%02d", count.index + 1)}"
  node_name  = var.node
  vm_id      = var.worker_vmid_start + count.index

  clone {
    vm_id = var.template_id
  }

  cpu {
    cores = var.worker_cores
  }

  memory {
    dedicated = var.worker_memory
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = var.worker_disk
  }

  initialization {
    user_account {
      username = var.ci_user
      password = var.ci_password
    }
  }

  tags = concat(var.tags, ["k8s", "worker", var.environment])
}
