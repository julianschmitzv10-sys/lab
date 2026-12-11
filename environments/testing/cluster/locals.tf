locals {
  networks = {
    cluster = {
      network_id       = resource.xenorchestra_network.cluster.id
      expected_ip_cidr = module.cluster_ipv4.network_cidr
    }
  }
  storage_repositories = {
    local = {
        sr_id = data.xenorchestra_sr.local_storage.id
        name_label = "local"
        size_in_Gb = 20
    }
  }
  default_domain_name = "${var.environment}.${var.project}.internal"
  # Uses var.cluster_domain_internal if provided; otherwise falls back to local.default_domain_name
  cluster_domain_internal = coalesce(var.cluster_domain_internal, local.default_domain_name)
}