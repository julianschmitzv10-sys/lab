module "XO_talos-cp" {
  source               = "git::https://github.com/julianschmitzv10-sys/xcp-ng.git//modules/XO_vm-cluster"
  node_count           = var.node_count_cp
  networks             = local.networks_cp
  cores                = local.cores_cp
  RAM_Gb               = local.RAM_Gb_cp
  node_name            = "${var.cluster_name}-cp"
  template_id          = local.template_id_cp
  storage_repositories = local.storage_repositories_cp
  cluster_name         = var.cluster_name
  tags                 = concat(var.tags, ["cp"])
}

module "XO_talos-wk" {
  source               = "git::https://github.com/julianschmitzv10-sys/xcp-ng.git//modules/XO_vm-cluster"
  node_count           = var.node_count_wk
  networks             = local.networks_wk
  cores                = local.cores_wk
  RAM_Gb               = local.RAM_Gb_wk
  node_name            = "${var.cluster_name}-wk"
  template_id          = local.template_id_wk
  storage_repositories = local.storage_repositories_wk
  cluster_name         = var.cluster_name
  tags                 = concat(var.tags, ["wk"])
}

data "http" "gateway_api_crds" {
  url = "https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.7.0/standard-install.yaml"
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
  # count                       = module.XO_talos-cp.node_count
  count = length(local.nodes.cp)
  # node                        = module.XO_talos-cp.ipv4_entrypoints[count.index]
  node = local.nodes.cp[count.index].ipv4
  config_patches = [
    templatefile("${path.module}/templates/config_patches/machine_patch_init.yaml.tftpl", {
      hostname = local.nodes.cp[count.index].name
    }),
    templatefile("${path.module}/templates/config_patches/cluster_patch_no_flannel.yaml.tftpl", {}),
    templatefile("${path.module}/templates/config_patches/cluster_patch_no_kube_proxy.yaml.tftpl", {}),
    templatefile("${path.module}/templates/config_patches/cluster_patch_cilium.yaml.tftpl", {
      manifest = local.cilium_manifests
    }),
    templatefile("${path.module}/templates/config_patches/cluster_patch_argocd.yaml.tftpl", {
      namespace = local.argocd_namespace
      manifest  = local.argocd_manifests
    })
  ]

  depends_on = [module.XO_talos-cp]
}

resource "talos_machine_configuration_apply" "worker" {
  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.worker.machine_configuration
  count                       = length(local.nodes.wk)
  node                        = local.nodes.wk[count.index].ipv4
  config_patches = [
    templatefile("${path.module}/templates/config_patches/machine_patch_init.yaml.tftpl", {
      hostname = local.nodes.wk[count.index].name
    }),
    # templatefile("${path.module}/templates/config_patches/cluster_patch_no_flannel.yaml.tftpl", {})
  ]

  depends_on = [module.XO_talos-wk]
}

data "helm_template" "cilium" {
  name         = "cilium"
  namespace    = "kube-system"
  repository   = "https://helm.cilium.io/"
  chart        = "cilium"
  version      = "1.20.5"
  kube_version = "1.21.0"

  include_crds = true # gateway api crds not included

  values = [
    file("${path.module}/helm/cilium-values.yaml")
  ]

  wait    = true
  timeout = 600

  depends_on = [module.XO_talos-cp]
}

data "helm_template" "argocd" {
  name         = "argocd"
  namespace    = local.argocd_namespace
  repository   = "https://argoproj.github.io/argo-helm"
  chart        = "argo-cd"
  version      = "v3.6.4"
  kube_version = "1.21.0"

  include_crds = true

  values = [
    templatefile("${path.module}/helm/argocd-values.yaml", {
      namespace     = local.argocd_namespace
      domain        = var.domain_internal
      gitops_repo   = var.gitops_repo
      target_branch = var.gitops_target_branch
    })
  ]

  depends_on = [module.XO_talos-cp]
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