data "aws_eks_cluster" "main" {
  name     = "aula10-dev-eks"
  provider = aws.us_east_2
}
