module "XO_vm-cluster" {
  source                 = "git::https://github.com/julianschmitzv10-sys/terraform-modules.git//modules/XO_vm-cluster?ref=v0.0.1"
  node_count             = 3
  resource_set_id        = data.terraform_remote_state.bootstrap.outputs.resource_set.id
  networks               = local.networks
  cores                  = 2
  RAM_Gb                 = 2
  node_name              = "demo"
  template_id            = data.xenorchestra_template.template.id
  cloud_config_extension = ""
  guest-tools-iso        = data.xenorchestra_vdi.guest-tools-iso.id
  storage_repositories   = local.storage_repositories
  cluster_name           = "demo"
  tags                   = ["testing"]
}