terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.63.0"
    }
  }

  backend "s3" {}
}

provider "proxmox" {
  endpoint  = var.proxmox_api_url
  insecure  = true
  api_token = "${var.proxmox_token_id}=${var.proxmox_token_secret}"
}

module "vm-debian" {
  source = "../../modules/vm-debian"

  vmid          = var.vmid
  name          = var.name
  template_id   = var.template_id
  cores         = var.cores
  memory        = var.memory
  disk_size     = var.disk_size
  network_bridge = var.network_bridge
  datastore     = var.datastore   
  node          = var.node
  tags          = var.tags
  environment   = var.environment
  ci_user       = var.ci_user
  ci_password   = var.ci_password  
}