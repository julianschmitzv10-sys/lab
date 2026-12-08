module "cluster_ipv4" {
  source = "../../../modules/v4network_ip"

  network_vlan_id       = var.cluster_network_vlan_id
  network_prefix        = var.cluster_network_prefix
  network_cp_entrypoint = var.cluster_cp_entrypoint
  network_dhcp_start    = var.cluster_network_dhcp_start
  network_dhcp_end      = var.cluster_network_dhcp_end
}

resource "xenorchestra_network" "cluster" {
  name_label        = "${var.cluster_network_name_prefix}${var.tf_dscr_suffix}"
  name_description  = var.cluster_network_name_dscr
  pool_id           = data.xenorchestra_pool.pool.id
  source_pif_device = var.cluster_network_pif
  vlan              = var.cluster_network_vlan_id
}

module "talos-1_cluster" {
  source = "../../../modules/XO_talos-cluster"

  node_count_cp        = 1
  node_count_wk        = 2
  networks             = local.networks
  endpoint_ipv4        = module.cluster_ipv4.cp_entrypoint_ip
  cores                = 2
  RAM_Gb_cp            = 2
  RAM_Gb_wk            = 4
  cluster_name         = "talos-1"
  template_id          = data.xenorchestra_template.template.id
  storage_repositories = local.storage_repositories
  tags                 = [var.project, var.environment]
}

resource "local_sensitive_file" "kubeconfig" {
  content = module.talos-1_cluster.kubeconfig
  filename = pathexpand("~/.kube/config")
  file_permission = "0600"
}

resource "local_sensitive_file" "talosconfig" {
  content = module.talos-1_cluster.talosconfig
  filename = pathexpand("~/.talos/config")
  file_permission = "0600"
}