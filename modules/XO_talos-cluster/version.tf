terraform {
  required_version = ">=1.13.11"
  required_providers {
    xenorchestra = {
      source  = "vatesfr/xenorchestra"
      version = ">=0.41.2"
    }
    talos = {
      source  = "siderolabs/talos"
      version = ">=0.12.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = ">=3.3.0"
    }
  }
}