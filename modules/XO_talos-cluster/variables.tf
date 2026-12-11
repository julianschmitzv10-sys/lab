variable "node_count_cp" {
  description = "Number of control plane nodes"
  type        = number
}

variable "node_count_wk" {
  description = "Number of worker nodes"
  type        = number
}

variable "networks" {
  description = "Networks atteched to each control plane node"
  type = map(object({
    network_id       = string
    expected_ip_cidr = string
  }))
}

variable "networks_cp" {
  description = "Networks atteched to each control plane node"
  type = map(object({
    network_id       = string
    expected_ip_cidr = string
  }))
  default = null
}

variable "networks_wk" {
  description = "Networks atteched to each worker node"
  type = map(object({
    network_id       = string
    expected_ip_cidr = string
  }))
  default = null
}

variable "endpoint" {
  description = "Full endpoint address of the control plane."
  type        = string
  default     = null
}

variable "endpoint_ipv4" {
  description = "Endpoint IPv4 address of the control plane."
  type        = string
  default     = null
}

variable "domain_internal" {
  description = "Internal cluster domain."
  type        = string
  default     = null
}

variable "cores" {
  description = "Number of CPU cores per control plane node"
  type        = number
  default     = 2
}

variable "cores_cp" {
  description = "Number of CPU cores per control plane node"
  type        = number
  default     = null
}

variable "cores_wk" {
  description = "Number of CPU cores per worker node"
  type        = number
  default     = null
}

variable "RAM_Gb" {
  description = "Gigabytes of RAM per control plane node"
  type        = number
  default     = 2
}

variable "RAM_Gb_cp" {
  description = "Gigabytes of RAM per control plane node"
  type        = number
  default     = null
}

variable "RAM_Gb_wk" {
  description = "Gigabytes of RAM per worker node"
  type        = number
  default     = null
}

variable "template_id" {
  description = "XO template id for control plane nodes"
  type        = string
}

variable "template_id_cp" {
  description = "XO template id for control plane nodes"
  type        = string
  default     = null
}

variable "template_id_wk" {
  description = "XO template id for worker nodes"
  type        = string
  default     = null
}

variable "storage_repositories" {
  description = "Storage repositories to use for control plane"
  type = map(object({
    sr_id      = string
    name_label = string
    size_in_Gb = number
  }))
}

variable "storage_repositories_cp" {
  description = "Storage repositories to use for control plane"
  type = map(object({
    sr_id      = string
    name_label = string
    size_in_Gb = number
  }))
  default = null
}

variable "storage_repositories_wk" {
  description = "Storage repositories to use for worker"
  type = map(object({
    sr_id      = string
    name_label = string
    size_in_Gb = number
  }))
  default = null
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

variable "tags" {
  description = "Tags added to the VMs"
  type        = list(string)
  default     = []
}

variable "environment" {
  description = "Name of the environment"
  type        = string
  default     = null
}