data "aws_eks_cluster" "this" {
  name     = "modlab-dev-eks"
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
