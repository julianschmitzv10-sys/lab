terraform {
  required_providers {
    xenorchestra = {
      source  = "vatesfr/xenorchestra"
      version = "0.41.2"
    }
  }
}

provider "xenorchestra" {
  insecure = var.xo_insecure
}