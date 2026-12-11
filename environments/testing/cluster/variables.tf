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

variable "cluster_name" {
  description = "Name of the cluster"
  type        = string
}

variable "gitops_repo" {
  description = "GitOps repository URL for ArgoCD"
  type        = string
}

variable "gitops_target_branch" {
  description = "Target GitOps branch"
  type        = string
  default     = "main"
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

variable "xo_pool_name" {
  description = "Name of the Xen Orchestra Pool."
  type        = string
}

variable "xo_sr_vm_disk_name" {
  description = "Name of the Storage Repository for VM storage."
  type        = string
}

variable "xo_vm_tpl_name" {
  description = "Template used to create VM."
  type        = string
}

