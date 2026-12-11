locals {
  cores_cp                = coalesce(var.cores_cp, var.cores)
  cores_wk                = coalesce(var.cores_wk, var.cores)
  RAM_Gb_cp               = coalesce(var.RAM_Gb_cp, var.RAM_Gb)
  RAM_Gb_wk               = coalesce(var.RAM_Gb_wk, var.RAM_Gb)
  template_id_cp          = coalesce(var.template_id_cp, var.template_id)
  template_id_wk          = coalesce(var.template_id_wk, var.template_id)
  networks_cp             = coalesce(var.networks_cp, var.networks)
  networks_wk             = coalesce(var.networks_wk, var.networks)
  storage_repositories_cp = coalesce(var.storage_repositories_cp, var.storage_repositories)
  storage_repositories_wk = coalesce(var.storage_repositories_wk, var.storage_repositories)
  endpoint                = var.endpoint != null ? var.endpoint : "https://${var.endpoint_ipv4}:6443"

  nodes = {
    cp = [
      for index, node in module.XO_talos-cp.nodes :
      {
        name = node.name
        ipv4 = node.ipv4
      }
    ]
    wk = [
      for index, node in module.XO_talos-wk.nodes :
      {
        name = node.name
        ipv4 = node.ipv4
      }
    ]
  }

  argocd_namespace = "argocd"

  namespaced_kinds = [
    "ConfigMap",
    "Secret",
    "Service",
    "ServiceAccount",
    "Deployment",
    "StatefullSet",
    "DaemonSet",
    "Pod",
    "Job",
    "CronJob",
    "Role",
    "RoleBinding",
    "NetworkPolicy",
    "Ingress",
    "HorizontalPodAutoscaler",
    "PodDisruptionBudget",
    "PersistentVolumeClaim",
    # Argo CD Custom Resources
    "Application",
    "ApplicationSet",
    "AppProject",
  ]

  argocd_resources = [
    for name, manifest in data.helm_template.argocd.manifests :
    yamldecode(manifest)
  ]

  argocd_resources_namespaced = [
    for resource in local.argocd_resources :
    merge(
      resource,

      contains(local.namespaced_kinds, resource.kind) ? {
        metadata = merge(
          resource.metadata,
          {
            namespace = local.argocd_namespace
          }
        )
      } : {},

      contains(["RoleBinding", "ClusterRoleBinding"], resource.kind) ? {
        subjects = [
          for subject in try(resource.subjects, []) :
          subject.kind == "ServiceAccount" ? merge(
            subject,
            {
              namespace = local.argocd_namespace
            }
          ) : subject
        ]
      } : {}
    )
  ]

  argo_root_application = [
    templatefile("${path.module}/templates/manifests/argocd-root-application.yaml.tftpl",
      {
        gitops_repo   = var.gitops_repo
        namespace     = local.argocd_namespace
        environment   = coalesce(var.environment, "/")
        target_branch = coalesce(var.gitops_target_branch, "main")
      }
    )
  ]

  argocd_manifests = join("\n---\n", [
    for resource in local.argocd_resources_namespaced :
    yamlencode(resource)
    ],
    local.argo_root_application
  )
  # argocd_manifests = join("\n---\n",[
  #   for id in sort(keys(data.kustomization_overlay.argocd.manifests)) :
  #   yamlencode(jsondecode(data.kustomization_overlay.argocd.manifests[id]))
  # ])
}
