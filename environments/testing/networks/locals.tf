locals {
  cluster_network_name = "${var.cluster_network_name_prefix}${var.tf_dscr_suffix}"

  default_domain_name = "${var.environment}.${var.project}.internal"
  # Uses var.cluster_domain_internal if provided; otherwise falls back to local.default_domain_name
  cluster_domain_internal = coalesce(var.cluster_domain_internal, local.default_domain_name)

}