output "k8s_cluster_info" {
  description = "Informations du cluster K8s en DEV"
  value = {
    masters      = module.k8s-cluster.master_vms
    workers      = module.k8s-cluster.worker_vms
  }
}