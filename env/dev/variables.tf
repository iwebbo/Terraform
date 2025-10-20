# Global Variables
variable "proxmox_api_url" {
  description = "API Proxmox Endpoint"
  type        = string
}

variable "proxmox_token_id" {
  description = "Token ID"
  type        = string
}

variable "proxmox_token_secret" {
  description = "Secret token Proxmox"
  type        = string
}

variable "environment" {
  type = string
}

variable "tags" {
  description = "Tags to apply to the VM"
  type        = list(string)
  default     = []
}

# Variable VM 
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
  description = "disk_size (in Go)."
  type        = number
  default     = 20
}

variable "datastore" {
  description = "Datastore (ex: local-lvm, ceph, etc.)."
  type        = string
  default     = "local-lvm"
}

variable "network_bridge" {
  description = "Nom du bridge réseau (ex: vmbr0)."
  type        = string
  default     = "vmbr0"
}

variable "ci_user" {
  description = "Username cloud-init."
  type        = string
}

variable "ci_password" {
  description = "Password cloud-init."
  type        = string
  sensitive   = true
}