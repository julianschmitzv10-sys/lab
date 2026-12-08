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
      source = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "xenorchestra" {}
provider "talos" {}