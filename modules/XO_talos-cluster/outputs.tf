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

##temporal:
# output "debug_argocd_namespaces" {
#   value = [
#     for r in local.argocd_resources_namespaced :
#     "${r.kind}/${r.metadata.name}: ${try(r.metadata.namespace, "NO NAMESPACE")}"
#   ]
# }

# output "debug_argocd_kinds" {
#   value = [
#     for r in local.argocd_resources :
#     {
#       kind = r.kind
#       name = r.metadata.name
#       whitelisted = contains(local.namespaced_kinds, r.kind)
#     }
#   ]
# }

# output "debug_argocd_manifest_counts" {
#   value = [
#     "helm-template: ${length(data.helm_template.argocd.manifests)}",
#     "transformed-local: ${length(local.argocd_resources_namespaced)}"
#   ]
# }