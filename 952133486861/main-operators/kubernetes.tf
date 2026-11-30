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




resource "terraform_data" "gateway_api_crds" {
  provisioner "local-exec" {
    command = <<EOT
      aws eks update-kubeconfig --name ${data.aws_eks_cluster.main.name} --region us-east-2
      kubectl apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.3.0/standard-install.yaml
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

  depends_on = [terraform_data.gateway_api_crds, helm_release.app_external_secrets]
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

  depends_on = [terraform_data.gateway_api_crds, helm_release.app_ingress]
}
