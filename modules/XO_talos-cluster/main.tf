module "XO_talos-cp" {
  source                 = "git::https://github.com/julianschmitzv10-sys/xcp-ng.git//modules/XO_vm-cluster"
  node_count             = var.node_count_cp
  networks               = local.networks_cp
  cores                  = local.cores_cp
  RAM_Gb                 = local.RAM_Gb_cp
  node_name              = "${var.cluster_name}-cp"
  template_id            = local.template_id_cp
  storage_repositories   = local.storage_repositories_cp
  cluster_name           = var.cluster_name
  tags                   = concat(var.tags, ["cp"])
}

module "XO_talos-wk" {
  source                 = "git::https://github.com/julianschmitzv10-sys/xcp-ng.git//modules/XO_vm-cluster"
  node_count             = var.node_count_wk
  networks               = local.networks_wk
  cores                  = local.cores_wk
  RAM_Gb                 = local.RAM_Gb_wk
  node_name              = "${var.cluster_name}-wk"
  template_id            = local.template_id_wk
  storage_repositories   = local.storage_repositories_wk
  cluster_name           = var.cluster_name
  tags                   = concat(var.tags, ["wk"])
}