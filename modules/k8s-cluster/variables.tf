variable "environment" {
  type        = string
  description = "Environment (e.g., dev, prod)"
}

variable "cluster_name" {
  type        = string
  description = "Cluster base name"
}

variable "template_id" {
  type        = string
  description = "Proxmox template name"
}

variable "node" {
  type        = string
  description = "Proxmox node name"
}

# --- Masters ---
variable "master_count" {
  type        = number
  description = "Number of master nodes"
}

variable "master_vmid_start" {
  type        = number
  description = "Starting VMID for master nodes"
}

variable "master_cores" {
  type        = number
  description = "CPU cores for master"
}

variable "master_memory" {
  type        = number
  description = "Memory (MB) for master"
}

variable "master_disk" {
  type        = number
  description = "Disk size (GB) for master"
}

# --- Workers ---
variable "worker_count" {
  type        = number
  description = "Number of worker nodes"
}

variable "worker_vmid_start" {
  type        = number
  description = "Starting VMID for worker nodes"
}

variable "worker_cores" {
  type        = number
  description = "CPU cores for workers"
}

variable "worker_memory" {
  type        = number
  description = "Memory (MB) for workers"
}

variable "worker_disk" {
  type        = number
  description = "Disk size (GB) for workers"
}

variable "ci_user" {
  description = "Nom d'utilisateur cloud-init."
  type        = string
  default     = "debian"
}

variable "ci_password" {
  description = "Mot de passe cloud-init."
  type        = string
  sensitive   = true
}

variable "tags" {
  type        = list(string)
  default     = []
  description = "List of tags applied to VMs"
}
