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
  tag         = var.cluster_network_vlan_id
  parent      = var.router_pif_cluster
}

resource "opnsense_interfaces_assignment" "cluster" {
  device      = opnsense_interfaces_vlan.cluster.device
  description = local.cluster_network_name
  ipv4_type   = "staticv4"
  # ipv4_address = "${var.cluster_network_gateway}/${var.cluster_network_prefix}"
  ipv4_address = "10.0.120.1/24"
  # ipv4_address = local.cluster_network_gateway_cidr
}

resource "opnsense_interfaces_vip" "cluster_cp" {
  mode        = "ipalias"
  interface   = resource.opnsense_interfaces_assignment.cluster.id
  network     = "10.0.120.254/32"
  description = "${var.tf_dscr_prefix} ${var.cluster_network_name_dscr} Control Plane"
}
