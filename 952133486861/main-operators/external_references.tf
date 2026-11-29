data "aws_eks_cluster" "main" {
  name     = "aula10-dev-eks"
  provider = aws.us_east_2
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
