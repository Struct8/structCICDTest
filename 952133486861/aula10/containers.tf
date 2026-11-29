resource "aws_eks_addon" "before_compute_eks-pod-identity-agent" {
  addon_name                  = "eks-pod-identity-agent"
  cluster_name                = aws_eks_cluster.main.name
  addon_version               = "v1.5.0-eksbuild.3"
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
  namespace_config {
    namespace = "kube-system"
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "eks-pod-identity-agent"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_eks_cluster" "main" {
  version                       = "1.36"
  name                          = "aula10-dev-eks"
  bootstrap_self_managed_addons = false
  deletion_protection           = false
  enabled_cluster_log_types     = ["api", "audit", "authenticator"]
  role_arn                      = aws_iam_role.eks_cluster.arn
  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = true
  }
  compute_config {
    enabled = false
  }
  encryption_config {
    resources = ["secrets"]
    provider {
      key_arn = aws_kms_key.eks.arn
    }
  }
  kubernetes_network_config {
    ip_family         = "ipv4"
    service_ipv4_cidr = "172.20.0.0/16"
    elastic_load_balancing {
      enabled = false
    }
  }
  lifecycle {
    ignore_changes = [bootstrap_self_managed_addons]
  }
  storage_config {
    block_storage {
      enabled = false
    }
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "aula10-dev-eks"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
  upgrade_policy {
    support_type = "STANDARD"
  }
  vpc_config {
    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = ["0.0.0.0/0"]
    subnet_ids              = [aws_subnet.private_us-east-2a.id, aws_subnet.private_us-east-2b.id, aws_subnet.private_us-east-2c.id]
  }
  depends_on = [aws_cloudwatch_log_group.eks, aws_iam_role_policy_attachment.AmazonEKSClusterPolicy_to_main_attach]
}

resource "aws_eks_node_group" "main" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "aula10-dev-eks-arm64"
  ami_type        = "AL2023_ARM_64_STANDARD"
  capacity_type   = "ON_DEMAND"
  instance_types  = ["c7g.large"]
  node_role_arn   = aws_iam_role.eks_node.arn
  subnet_ids      = [aws_subnet.private_us-east-2a.id, aws_subnet.private_us-east-2b.id, aws_subnet.private_us-east-2c.id]
  labels = {
    node-group = "arm64-compute"
  }
  launch_template {
    version = "1"
    id      = aws_launch_template.eks_node.id
  }
  node_repair_config {
    enabled = true
  }
  scaling_config {
    desired_size = 2
    max_size     = 4
    min_size     = 2
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "aula10-dev-eks-arm64"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
  update_config {
    max_unavailable = 1
  }
  depends_on = [aws_route_table_association.aws_route_table_association_private_us_east_2a_private_us_east_2a, aws_route.route_private_us-east-2a_to_main_ipv4, aws_route_table_association.aws_route_table_association_private_us_east_2b_private_us_east_2b, aws_route.route_private_us-east-2b_to_main_ipv4, aws_route_table_association.aws_route_table_association_private_us_east_2c_private_us_east_2c, aws_route.route_private_us-east-2c_to_main_ipv4, aws_iam_role_policy_attachment.AmazonEKSWorkerNodePolicy_to_main_attach, aws_iam_role_policy_attachment.AmazonEKS_CNI_Policy_to_main_attach, aws_iam_role_policy_attachment.AmazonEC2ContainerRegistryReadOnly_to_main_attach, aws_iam_role_policy_attachment.AmazonEC2ContainerRegistryPullOnly_to_main_attach]
}

resource "aws_eks_pod_identity_association" "external_secrets" {
  cluster_name         = aws_eks_cluster.main.name
  disable_session_tags = false
  namespace            = "external-secrets"
  role_arn             = aws_iam_role.external_secrets.arn
  service_account      = "external-secrets"
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "external_secrets"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}
