terraform {
  required_providers {
    xenorchestra = {
      source  = "vatesfr/xenorchestra"
      version = "~>0.42.0"
    }
    talos = {
      source  = "siderolabs/talos"
      version = "~>0.12.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
    opnsense = {
      source  = "biptec/opnsense"
      version = "0.29.45"
    }
    helm = {
      source = "hashicorp/helm"
      version = "~>3.3"
    }
  }
}

provider "xenorchestra" {}
provider "talos" {}
provider "opnsense" {}
provider "helm" {
  # kubernetes = {
  #   config_path = "~/.kube/config"
  # }
}