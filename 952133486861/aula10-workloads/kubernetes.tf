resource "kubernetes_namespace" "uptime-kuma" {
  metadata {
    name = "uptime-kuma"
    labels = {
      "gateway.aula10.io/access" = "kong"
    }
  }
}
