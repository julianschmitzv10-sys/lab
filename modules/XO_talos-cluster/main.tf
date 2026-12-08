module "XO_talos-cp" {
  source                 = "git::https://github.com/julianschmitzv10-sys/xcp-ng.git//modules/XO_vm-cluster"
  node_count             = var.node_count_cp
  networks               = local.networks_cp
  cores                  = local.cores_cp
  RAM_Gb                 = local.RAM_Gb_cp
  node_name              = "${var.cluster_name}-cp"
  template_id            = local.template_id_cp
  storage_repositories   = local.storage_repositories_cp
  cluster_name           = var.cluster_name
  tags                   = concat(var.tags, ["cp"])
}

module "XO_talos-wk" {
  source                 = "git::https://github.com/julianschmitzv10-sys/xcp-ng.git//modules/XO_vm-cluster"
  node_count             = var.node_count_wk
  networks               = local.networks_wk
  cores                  = local.cores_wk
  RAM_Gb                 = local.RAM_Gb_wk
  node_name              = "${var.cluster_name}-wk"
  template_id            = local.template_id_wk
  storage_repositories   = local.storage_repositories_wk
  cluster_name           = var.cluster_name
  tags                   = concat(var.tags, ["wk"])
}

# Talos cluster configuration
resource "talos_machine_secrets" "this" {}

# Generate machine configurations in order to get the cloud-init userdata
data "talos_machine_configuration" "controlplane" {
  cluster_name     = var.cluster_name
  cluster_endpoint = local.endpoint
  machine_type     = "controlplane"
  machine_secrets  = talos_machine_secrets.this.machine_secrets
}

data "talos_machine_configuration" "worker" {
  cluster_name     = var.cluster_name
  cluster_endpoint = local.endpoint
  machine_type     = "worker"
  machine_secrets  = talos_machine_secrets.this.machine_secrets
}

data "talos_client_configuration" "this" {
  cluster_name         = var.cluster_name
  client_configuration = talos_machine_secrets.this.client_configuration
  endpoints            = module.XO_talos-cp.ipv4_entrypoints

  depends_on = [module.XO_talos-cp]
}

resource "talos_machine_configuration_apply" "controlplane" {
  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.controlplane.machine_configuration
  count                       = module.XO_talos-cp.node_count
  node                        = module.XO_talos-cp.ipv4_entrypoints[count.index]

  depends_on = [module.XO_talos-cp]
}

resource "talos_machine_configuration_apply" "worker" {
  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.worker.machine_configuration
  count                       = module.XO_talos-wk.node_count
  node                        = module.XO_talos-wk.ipv4_entrypoints[count.index]

  depends_on = [module.XO_talos-wk]
}

resource "talos_machine_bootstrap" "this" {
  client_configuration = talos_machine_secrets.this.client_configuration
  node                 = module.XO_talos-cp.ipv4_entrypoints[0]

  depends_on = [talos_machine_configuration_apply.controlplane]
}

resource "talos_cluster_kubeconfig" "this" {
  client_configuration = talos_machine_secrets.this.client_configuration
  node                 = module.XO_talos-cp.ipv4_entrypoints[0]

  depends_on = [talos_machine_bootstrap.this]
}