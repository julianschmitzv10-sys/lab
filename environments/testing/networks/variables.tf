variable "project" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Name of the environment"
  type        = string
}

variable "tf_dscr_prefix" {
  description = "Prefix for descriptions"
  type        = string
}

variable "tf_dscr_suffix" {
  description = "Suffix for descriptions"
  type        = string
}

variable "cluster_network_name_prefix" {
  description = "Prefix to the name of the cluster network"
  type        = string
}

variable "cluster_network_name_dscr" {
  description = "Description of the cluster network"
  type        = string
}

variable "cluster_network_pif" {
  description = "Name of physical interface on host to use for the cluster network"
  type        = string
}

variable "cluster_network_vlan_id" {
  description = "VLAN ID of the cluster network"
  type        = number
}


variable "cluster_network_prefix" {
  description = "CIDR prefix of the cluster network"
  type        = number
}

variable "cluster_cp_entrypoint" {
  description = "Host number used for controlplane entrypoint."
  type        = number
}

variable "cluster_domain_internal" {
  description = "Internal cluster domain."
  type        = string
  default     = null
}

variable "cluster_network_dhcp_start" {
  description = "First DHCP host address."
  type        = number
}

variable "cluster_network_dhcp_end" {
  description = "Last DHCP host address."
  type        = number
}

variable "router_pif_cluster" {
  description = "Name of physical interface on router to use for the cluster network"
  type        = string
}
