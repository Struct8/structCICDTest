resource "aws_cloudwatch_log_group" "eks" {
  name              = "/aws/eks/aula10-dev-eks/cluster"
  log_group_class   = "STANDARD"
  retention_in_days = 30
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "eks"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_cloudwatch_log_group" "vpc_flow_log" {
  name              = "/aws/vpc/aula10-dev/flow-logs"
  log_group_class   = "STANDARD"
  retention_in_days = 14
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "vpc_flow_log"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}
