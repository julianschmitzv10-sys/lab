output "talosconfig" {
  value     = data.talos_client_configuration.this.talos_config
  sensitive = true
}

output "kubeconfig" {
  value     = talos_cluster_kubeconfig.this.kubeconfig_raw
  sensitive = true
}

output "node_count_cp" {
  value = module.XO_talos-cp.node_count
}

output "nodes" {
  value = local.nodes
}