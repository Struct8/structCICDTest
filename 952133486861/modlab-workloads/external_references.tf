data "aws_eks_cluster" "this" {
  name     = "modlab-dev-eks"
  provider = aws.us_east_2
}
