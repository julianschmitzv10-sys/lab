output "vid" {
  description = "VLAN ID"
  value       = var.network_vlan_id
}

output "prefix" {
  description = "IPv4 network prefix."
  value       = var.network_prefix
}

output "network_ip" {
  description = "IPv4 network address."
  value       = local.network_ip
}

output "network_cidr" {
  description = "IPv4 network in CIDR notation."
  value       = local.network_cidr
}

output "gateway_ip" {
  description = "IPv4 address of the default gateway."
  value       = local.gateway_ip
}

output "gateway_cidr" {
  description = "IPv4 address of the default gateway including prefix."
  value       = local.gateway_cidr
}

output "cp_entrypoint_ip" {
  description = "IPv4 address of the controlplane entrypoint."
  value       = local.cp_entrypoint_ip
}

output "cp_entrypoint_cidr" {
  description = "IPv4 address of the controlplane entrypoint including prefix."
  value       = local.cp_entrypoint_cidr
}

output "dhcp_start" {
  description = "First IPv4 address of DHCP range."
  value       = local.dhcp_start
}

output "dhcp_end" {
  description = "Last IPv4 address of the DHCP range."
  value       = local.dhcp_end
}