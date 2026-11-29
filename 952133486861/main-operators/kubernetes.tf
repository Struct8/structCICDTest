resource "helm_release" "argocd_applications" {
  version    = "1.4.1"
  name       = "argocd-apps"
  chart      = "argocd-apps"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  repository = "https://argoproj.github.io/argo-helm"
  timeout    = 600
  values = [
    yamlencode({
        applications = {
          argocd-root-struct8-structcicdtest = {
            name       = "argocd-root-struct8-structcicdtest"
            namespace  = "argocd"
            finalizers = ["resources-finalizer.argocd.argoproj.io"]
            project    = "default"
            source = {
              repoURL        = "https://github.com/Struct8/structCICDTest.git"
              targetRevision = "HEAD"
              path           = "."
              directory = {
                recurse = true
                include = "{**/application-*.bewi1tfdvpc0gn39jjnhd.yaml,**/imageupdater-*.bewi1tfdvpc0gn39jjnhd.yaml}"
              }
            }
            destination = {
              server    = "https://kubernetes.default.svc"
              namespace = "argocd"
            }
            syncPolicy = {
              automated = {
                prune      = true
                selfHeal   = true
                allowEmpty = true
              }
            }
          }
        }
      })
  ]
  depends_on = [helm_release.argocd_projects, helm_release.helm_argocd, kubernetes_namespace.argocd, helm_release.app_external_secrets, helm_release.app_ingress, helm_release.app_reloader]
}

resource "helm_release" "argocd_projects" {
  version    = "1.4.1"
  name       = "argocd-projects"
  chart      = "argocd-apps"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  repository = "https://argoproj.github.io/argo-helm"
  timeout    = 600
  values = [
    yamlencode({
        projects = {
          aula10 = {
            name        = "aula10"
            namespace   = "argocd"
            description = ""
            sourceRepos = ["https://github.com/Struct8/structCICDTest.git"]
            destinations = [
              {
                server    = "https://kubernetes.default.svc"
                namespace = "*"
              }
            ]
            clusterResourceWhitelist = [
              {
                group = "*"
                kind  = "*"
              }
            ]
          }
        }
      })
  ]
  depends_on = [helm_release.helm_argocd, kubernetes_namespace.argocd, helm_release.app_external_secrets, helm_release.app_ingress, helm_release.app_reloader]
}

resource "helm_release" "helm_argocd" {
  name             = "argocd"
  atomic           = true
  chart            = "argo-cd"
  create_namespace = false
  namespace        = kubernetes_namespace.argocd.metadata[0].name
  repository       = "https://argoproj.github.io/argo-helm"
  timeout          = 600
  wait             = true
  values = [
    yamlencode({
        configs = {
          repositories = {
            struct8-structcicdtest = {
              name = "struct8-structcicdtest"
              url  = "https://github.com/Struct8/structCICDTest.git"
              type = "git"
            }
          }
        }
        server = {
          extraArgs = ["--insecure"]
        }
      })
  ]
  depends_on = [kubernetes_namespace.argocd]
}

resource "kubernetes_namespace" "argocd" {
  metadata {
    name = "argocd"
  }
  depends_on = [helm_release.app_external_secrets, helm_release.app_ingress, helm_release.app_reloader]
}




resource "helm_release" "app_external_secrets" {
  name             = "external-secrets"
  chart            = "external-secrets"
  repository       = "https://charts.external-secrets.io"
  version          = "2.15.0"
  namespace        = "external-secrets"
  reuse_values     = true
  create_namespace = true
  atomic           = false
  wait             = true
  cleanup_on_fail  = false
  timeout          = 300
}

resource "helm_release" "app_ingress" {
  name             = "kong"
  chart            = "ingress"
  repository       = "https://charts.konghq.com"
  version          = "0.24.0"
  namespace        = "kong"
  reuse_values     = true
  create_namespace = true
  atomic           = false
  wait             = true
  cleanup_on_fail  = false
  timeout          = 900

  depends_on = [helm_release.app_external_secrets]
}

resource "helm_release" "app_reloader" {
  name             = "reloader"
  chart            = "reloader"
  repository       = "oci://ghcr.io/stakater/charts"
  version          = "2.2.21"
  namespace        = "reloader"
  reuse_values     = true
  create_namespace = true
  atomic           = false
  wait             = true
  cleanup_on_fail  = false
  timeout          = 300

  depends_on = [helm_release.app_ingress]
}
