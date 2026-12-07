module "cluster_ipv4" {
  source = "../../../modules/v4network_ip"

  network_vlan_id       = var.cluster_network_vlan_id
  network_prefix        = var.cluster_network_prefix
  network_cp_entrypoint = var.cluster_cp_entrypoint
  network_dhcp_start    = var.cluster_network_dhcp_start
  network_dhcp_end      = var.cluster_network_dhcp_end
}

resource "xenorchestra_network" "cluster" {
  name_label = "${var.cluster_network_name_prefix}${var.tf_dscr_suffix}"
  name_description = var.cluster_network_name_dscr
  pool_id = data.xenorchestra_pool.pool.id
  source_pif_device = var.cluster_network_pif
  vlan = var.cluster_network_vlan_id
}

module "XO_vm-cluster" {
  source                 = "git::https://github.com/julianschmitzv10-sys/xcp-ng.git//modules/XO_vm-cluster"
  node_count             = 3
  networks               = local.networks
  cores                  = 2
  RAM_Gb                 = 2
  node_name              = "demo"
  template_id            = data.xenorchestra_template.template.id
  storage_repositories   = local.storage_repositories
  cluster_name           = "demo"
  tags                   = [var.project,var.environment]
}