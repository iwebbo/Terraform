# Terraform Proxmox Repository

## Technologies 

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white) ![Proxmox](https://img.shields.io/badge/Proxmox-E57000?style=for-the-badge&logo=proxmox&logoColor=white) ![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white) ![Debian](https://img.shields.io/badge/Debian-A81D33?style=for-the-badge&logo=debian&logoColor=white)

## 📋 Description

This repository contains Terraform modules to automate infrastructure deployment on Proxmox VE. It enables easy creation of:
- Individual Debian VMs
- Complete Kubernetes clusters (masters + workers)

The Terraform state is securely stored on an S3 backend (MinIO).

## 📌 Prerequisites

- **Terraform** >= 1.5
- **Proxmox VE** with API enabled
- **S3 Backend** (MinIO or AWS S3)
- **Cloud-init templates** configured on Proxmox:
  - `debian-12-minimal` for Debian VMs
  - K8s template for Kubernetes clusters
- **Proxmox API Token** with necessary permissions

## 🏗️ Architecture
```
.
├── main.tf              # Main configuration
├── variables.tf         # Variable declarations
├── outputs.tf          # Terraform outputs
├── terraform.tfvars    # Variable values (non-sensitive)
├── secrets.tfvars      # Sensitive values (gitignored)
├── backend.hcl         # S3 backend configuration
└── modules/
    ├── vm-debian/      # Module for standalone Debian VMs
    └── k8s-cluster/    # Module for Kubernetes clusters
```

## ⚙️ Configuration

### 1. S3 Backend (MinIO)

Create a `backend.hcl` file:
```hcl
bucket = "terraform"
key    = "terraform_dev.tfstate"
region = "us-east-1"

access_key = "minio-admin"
secret_key = "SecurePassword123!MinIO"

endpoints = {
  s3 = "http://minio.example.com:9000"
}

skip_credentials_validation = true
skip_metadata_api_check     = true
skip_region_validation      = true
skip_requesting_account_id  = true
use_path_style              = true
```

### 2. Proxmox Secrets

Create a `secrets.tfvars` file (**do not** commit):
```hcl
proxmox_token_id     = "terraform@pve!api-token"
proxmox_token_secret = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
```

### 3. Infrastructure Variables

Edit `terraform.tfvars` according to your needs:
```hcl
environment     = "production"
proxmox_api_url = "https://proxmox.example.com:8006/api2/json"

# Debian VM Configuration
vmid     = 150
name     = "web-server-prod-01"
template = "debian-12-minimal"
cores    = 4
memory   = 8192
disk     = "50G"
node     = "pve-node1"
tags     = ["production", "webserver"]

# K8s Cluster Configuration (optional)
cluster_name      = "k8s-production"
k8s_template      = "debian-k8s-template"
master_count      = 3
master_vmid_start = 300
master_cores      = 4
master_memory     = 8192
master_disk       = "100G"
worker_count      = 5
worker_vmid_start = 320
worker_cores      = 8
worker_memory     = 16384
worker_disk       = "200G"
```

**Example values for different environments:**

| Environment | VM Type | Cores | Memory | Disk |
|-------------|---------|-------|--------|------|
| Development | Small VM | 2 | 4096 MB | 30G |
| Staging | Medium VM | 4 | 8192 MB | 80G |
| Production | Large VM | 8 | 16384 MB | 150G |
| K8s Master | Control Plane | 4 | 8192 MB | 100G |
| K8s Worker | Workload | 8-16 | 16384-32768 MB | 200G-500G |

## 🚀 Usage

### Initialization
```bash
terraform init -backend-config=backend.hcl
```

### Planning
```bash
terraform plan -var-file="secrets.tfvars"
```

### Apply
```bash
terraform apply -var-file="secrets.tfvars"
```

### Destroy
```bash
terraform destroy -var-file="secrets.tfvars"
```

## 📦 Modules

### Module `vm-debian`

Creates a standalone Debian VM from a cloud-init template.

**Main inputs:**
- `vmid`: VM ID on Proxmox
- `name`: VM name
- `template`: Template name to clone
- `cores`, `memory`, `disk`: Allocated resources
- `node`: Target Proxmox node
- `tags`: Tags to apply

### Module `k8s-cluster`

Deploys a complete Kubernetes cluster with:
- Master nodes (high availability capable)
- Worker nodes (scalable)
- Automatic tagging (k8s, master/worker, environment)

**Main inputs:**
- `cluster_name`: Cluster name
- `master_count` / `worker_count`: Number of nodes
- `master_vmid_start` / `worker_vmid_start`: Starting IDs
- Separate CPU/RAM/Disk configurations for masters and workers

## 📤 Outputs

The `vm_debian` output returns information about created VMs:
- VM name
- IP address (if available)
- Proxmox node

## 🔒 Security

- **Never commit** `secrets.tfvars` and `backend.hcl` with real credentials
- Add these files to `.gitignore`
- Use environment variables or a secrets manager in production
- Restrict Proxmox API token permissions to the bare minimum

## ⚠️ Important Notes

- **Known bug**: The `telmate/proxmox` provider version is pinned to 2.9.3 due to issues with versions > 2.9.X
- The `lifecycle.ignore_changes = [network]` prevents unwanted network modifications after initial deployment
- VMs use cloud-init with the `debian` user by default

## 📚 Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [Proxmox Provider](https://registry.terraform.io/providers/Telmate/proxmox/latest/docs)
- [Proxmox VE Documentation](https://pve.proxmox.com/pve-docs/)