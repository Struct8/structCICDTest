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
                include = "{**/application-*.dcmxiy0fartbsc78qhyex.yaml,**/imageupdater-*.dcmxiy0fartbsc78qhyex.yaml}"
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
  depends_on = [helm_release.argocd_projects, helm_release.helm_argocd, kubernetes_namespace.argocd, kubernetes_namespace.monitoring, helm_release.app_external_secrets, helm_release.app_kong_operator, helm_release.app_kube_prometheus_stack]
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
          modlab = {
            name        = "modlab"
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
  depends_on = [helm_release.helm_argocd, kubernetes_namespace.argocd, kubernetes_namespace.monitoring, helm_release.app_external_secrets, helm_release.app_kong_operator, helm_release.app_kube_prometheus_stack]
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
  depends_on = [helm_release.app_external_secrets, helm_release.app_kong_operator, helm_release.app_kube_prometheus_stack]
}

resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = "monitoring"
  }
  depends_on = [helm_release.app_external_secrets, helm_release.app_kong_operator, helm_release.app_kube_prometheus_stack]
}




resource "terraform_data" "gateway_api_crds" {
  provisioner "local-exec" {
    command = <<EOT
      aws eks update-kubeconfig --name ${data.aws_eks_cluster.this.name} --region us-east-2
      kubectl apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.5.1/standard-install.yaml
    EOT
  }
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

  depends_on = [terraform_data.gateway_api_crds]
}

resource "helm_release" "app_kong_operator" {
  name             = "kong-operator"
  chart            = "kong-operator"
  repository       = "https://charts.konghq.com"
  version          = "1.3.1"
  namespace        = "kong-operator-system"
  create_namespace = true
  atomic           = true
  wait             = true
  cleanup_on_fail  = true
  timeout          = 600

  depends_on = [terraform_data.gateway_api_crds, helm_release.app_external_secrets]
}

resource "helm_release" "app_kube_prometheus_stack" {
  name             = "kube-prometheus-stack"
  chart            = "kube-prometheus-stack"
  repository       = "https://prometheus-community.github.io/helm-charts"
  version          = "65.2.0"
  namespace        = "kube-prometheus-stack-system"
  create_namespace = true
  atomic           = true
  wait             = true
  cleanup_on_fail  = true
  timeout          = 600

  values = [
    yamlencode({
        "prometheusOperator" = {
          "enabled" = true
        }
        "prometheus" = {
          "enabled" = false
        }
        "alertmanager" = {
          "enabled" = false
        }
        "grafana" = {
          "enabled" = false
        }
        "kubeStateMetrics" = {
          "enabled" = true
        }
        "nodeExporter" = {
          "enabled" = false
        }
    })
  ]

  depends_on = [helm_release.app_kong_operator]
}
