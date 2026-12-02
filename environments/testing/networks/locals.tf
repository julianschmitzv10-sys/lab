locals {
  cluster_network_name         = "${var.cluster_network_name_prefix}${var.tf_dscr_suffix}"
  cluster_network_gateway_cidr = "${var.cluster_network_gateway}/${var.cluster_network_prefix}"
}