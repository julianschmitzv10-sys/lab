locals {
  network_octet_vid = var.network_prefix / 8

  network_cidr = var.network_prefix == 16 ? (
    "10.${var.network_vlan_id}.0.0/16"
    ) : (
    "10.0.${var.network_vlan_id}.0/24"
  )

  network_ip = cidrhost(local.network_cidr, 0)

  gateway_ip   = cidrhost(local.network_cidr, var.network_gateway)
  gateway_cidr = "${local.gateway_ip}/${var.network_prefix}"

  cp_entrypoint_ip = cidrhost(local.network_cidr, var.network_cp_entrypoint)
  cp_entrypoint_cidr ="${local.cp_entrypoint_ip}/${var.network_prefix}"

  dhcp_start = cidrhost(local.network_cidr, var.network_dhcp_start)
  dhcp_end   = cidrhost(local.network_cidr, var.network_dhcp_end)
}

