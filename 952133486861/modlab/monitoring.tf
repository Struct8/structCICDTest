resource "aws_cloudwatch_log_group" "this" {
  name              = "/aws/eks/modlab-dev-eks/cluster"
  log_group_class   = "STANDARD"
  retention_in_days = 90
  tags = {
    Name           = "/aws/eks/modlab-dev-eks/cluster"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}
