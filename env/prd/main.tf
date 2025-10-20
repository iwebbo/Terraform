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

module "k8s-cluster" {
  source = "../../modules/k8s-cluster"

  environment       = var.environment
  cluster_name      = var.cluster_name
  template_id       = var.template_id
  node              = var.node
  ci_user           = var.ci_user
  ci_password       = var.ci_password

  # Master configurations
  master_count      = var.master_count
  master_vmid_start = var.master_vmid_start
  master_cores      = var.master_cores
  master_memory     = var.master_memory
  master_disk       = var.master_disk

  # Worker configuration
  worker_count      = var.worker_count
  worker_vmid_start = var.worker_vmid_start
  worker_cores      = var.worker_cores
  worker_memory     = var.worker_memory
  worker_disk       = var.worker_disk

  tags              = var.tags
}