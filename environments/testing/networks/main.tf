module "cluster_ipv4" {
  source = "../../../modules/v4network_ip"

  network_vlan_id       = var.cluster_network_vlan_id
  network_prefix        = var.cluster_network_prefix
  network_cp_entrypoint = var.cluster_cp_entrypoint
  network_dhcp_start    = var.cluster_network_dhcp_start
  network_dhcp_end      = var.cluster_network_dhcp_end
}


resource "opnsense_firewall_alias" "cluster-prv-addresses" {
  name        = "prv_net_ips${var.tf_dscr_suffix}"
  description = "${var.tf_dscr_prefix} Private Network IPs"

  type = "network"
  content = [
    "10.0.0.0/8",
    "176.16.0.0/12",
    "192.168.0.0/16"
  ]

  stats = true
}

resource "opnsense_interfaces_vlan" "cluster" {
  device      = format("vlan0%04d", var.cluster_network_vlan_id)
  description = "${var.tf_dscr_prefix} ${var.cluster_network_name_dscr}"
  # tag         = var.cluster_network_vlan_id
  tag    = module.cluster_ipv4.vid
  parent = var.router_pif_cluster
}

resource "opnsense_interfaces_assignment" "cluster" {
  device       = opnsense_interfaces_vlan.cluster.device
  description  = local.cluster_network_name
  ipv4_type    = "staticv4"
  ipv4_address = "10.0.120.1/24"
  # ipv4_address = module.cluster_ipv4.gateway_cidr
}

resource "opnsense_dnsmasq_range" "cluster" {
  description   = "${local.cluster_network_name} IPv4 range"
  interface     = resource.opnsense_interfaces_assignment.cluster.id #"opt11"
  start_address = module.cluster_ipv4.dhcp_start
  end_address   = module.cluster_ipv4.dhcp_end
  lease_time    = 4000
  domain        = local.cluster_domain_internal
}

## TODO
## Add interface to dhcp
# Singleton: import it first, then manage it.
# import {
#   to = opnsense_dnsmasq_settings.this
#   id = "dnsmasq_settings"
# }

# # DHCP-only dnsmasq next to Unbound: port 0 turns dnsmasq's DNS off.
# resource "opnsense_dnsmasq_settings" "this" {
#   enabled    = true
#   interfaces = ["lan", "opt1", "opt10"]
#   port       = 0
# }

resource "opnsense_interfaces_vip" "cluster_cp" {
  description = "${var.tf_dscr_prefix} ${var.cluster_network_name_dscr} Control Plane"
  mode        = "ipalias"
  interface   = resource.opnsense_interfaces_assignment.cluster.id
  network     = module.cluster_ipv4.cp_entrypoint_cidr
}
