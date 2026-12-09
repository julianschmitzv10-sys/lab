locals {
  cores_cp                = coalesce(var.cores_cp, var.cores)
  cores_wk                = coalesce(var.cores_wk, var.cores)
  RAM_Gb_cp               = coalesce(var.RAM_Gb_cp, var.RAM_Gb)
  RAM_Gb_wk               = coalesce(var.RAM_Gb_wk, var.RAM_Gb)
  template_id_cp          = coalesce(var.template_id_cp, var.template_id)
  template_id_wk          = coalesce(var.template_id_wk, var.template_id)
  networks_cp             = coalesce(var.networks_cp, var.networks)
  networks_wk             = coalesce(var.networks_wk, var.networks)
  storage_repositories_cp = coalesce(var.storage_repositories_cp, var.storage_repositories)
  storage_repositories_wk = coalesce(var.storage_repositories_wk, var.storage_repositories)
  endpoint                = var.endpoint != null ? var.endpoint : "https://${var.endpoint_ipv4}:6443"

  nodes = {
    cp = [
      for index, node in module.XO_talos-cp.nodes :
        {
          name = node.name
          ipv4 = node.ipv4
        }
    ]      
    wk = [
      for index, node in module.XO_talos-wk.nodes :
        {
          name = node.name
          ipv4 = node.ipv4
        }
    ] 
  }

  argocd_namespace = "argocd"
}
