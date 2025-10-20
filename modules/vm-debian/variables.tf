variable "environment" {
  type = string
}

variable "vmid" {
  description = "VM ID on Proxmox"
  type        = number
}

variable "name" {
  description = "Name of the VM"
  type        = string
}

variable "template_id" {
  description = "Template name to clone"
  type        = string
}

variable "cores" {
  description = "Number of CPU cores"
  type        = number
}

variable "memory" {
  description = "Amount of RAM in MB"
  type        = number
}

variable "node" {
  description = "Proxmox node where the VM will be created"
  type        = string
}

variable "disk_size" {
  description = "Taille du disque principal (en Go)."
  type        = number
  default     = 20
}

variable "datastore" {
  description = "Nom du datastore (ex: local-lvm, ceph, etc.)."
  type        = string
  default     = "local-lvm"
}

variable "network_bridge" {
  description = "Nom du bridge réseau (ex: vmbr0)."
  type        = string
  default     = "vmbr0"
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
  description = "Tags to apply to the VM"
  type        = list(string)
  default     = []
}