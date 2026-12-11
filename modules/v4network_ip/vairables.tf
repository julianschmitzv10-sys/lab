variable "network_vlan_id" {
  description = "VLAN ID used to derive the IPv4 network."
  type        = number

  validation {
    condition     = var.network_vlan_id >= 1 && var.network_vlan_id <= 255
    error_message = "network_vlan_id must be between 1 and 255, because it's used inside the IPv4 network address."
  }
}

variable "network_prefix" {
  description = "IPv4 network prefix. Supported values are 16 and 24."
  type        = number

  validation {
    condition     = contains([16, 24], var.network_prefix)
    error_message = "network_prefix must be either 16 or 24."
  }
}

variable "network_gateway" {
  description = "Host number used for the default gateway."
  type        = number
  default     = 1

  validation {
    condition     = var.network_gateway >= 1 && var.network_gateway <= 254
    error_message = "network_gateway must be between 1 and 254."
  }
}

variable "network_cp_entrypoint" {
  description = "Host number used for controlplane entrypoint."
  type        = number
  default     = 254

  validation {
    condition     = var.network_cp_entrypoint >= 1 && var.network_cp_entrypoint <= 254
    error_message = "network_cp_entrypoint must be between 1 and 254."
  }
}

variable "network_dhcp_start" {
  description = "First DHCP host address."
  type        = number

  validation {
    condition     = var.network_dhcp_start >= 1 && var.network_dhcp_start <= 254
    error_message = "network_dhcp_start must be between 1 and 254."
  }
}

variable "network_dhcp_end" {
  description = "Last DHCP host address."
  type        = number

  validation {
    condition     = var.network_dhcp_end >= 1 && var.network_dhcp_end <= 254
    error_message = "network_dhcp_end must be between 1 and 254."
  }
}