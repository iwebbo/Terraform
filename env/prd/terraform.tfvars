environment = "prd"
proxmox_api_url = "http://203.0.113.10"

cluster_name      = "k8s-prod"
template_id       = "ID"
node              = "pve"

master_count      = 1
master_vmid_start = 201
master_cores      = 2
master_memory     = 2048
master_disk       = 50

worker_count      = 1
worker_vmid_start = 211
worker_cores      = 4
worker_memory     = 8192
worker_disk       = 140

ci_user = "someuser"
ci_password = "somepassword"
tags = ["kubernetes", "prod"]