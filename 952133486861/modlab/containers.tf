resource "aws_eks_cluster" "this" {
  version                       = "1.36"
  name                          = "modlab-dev-eks"
  bootstrap_self_managed_addons = false
  deletion_protection           = false
  enabled_cluster_log_types     = ["api", "audit", "authenticator"]
  role_arn                      = aws_iam_role.eks_this.arn
  access_config {
    authentication_mode                         = "API_AND_CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = false
  }
  compute_config {
    enabled = false
  }
  encryption_config {
    resources = ["secrets"]
    provider {
      key_arn = aws_kms_key.this.arn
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
    ignore_changes = [bootstrap_self_managed_addons, access_config[0].bootstrap_cluster_creator_admin_permissions]
  }
  storage_config {
    block_storage {
      enabled = false
    }
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-eks"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
  upgrade_policy {
    support_type = "EXTENDED"
  }
  vpc_config {
    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = ["45.237.110.204/32"]
    security_group_ids      = [aws_security_group.cluster.id]
    subnet_ids              = [aws_subnet.private_1.id, aws_subnet.private_0.id]
  }
  depends_on = [aws_cloudwatch_log_group.this, aws_iam_role_policy_attachment.AmazonEKSClusterPolicy_to_this_attach, aws_iam_role_policy_attachment.cluster_encryption_to_eks_this_attach]
}

resource "aws_eks_node_group" "this" {
  cluster_name    = aws_eks_cluster.this.name
  node_group_name = "default-dc7fb84c2ae9bdeecf262e7c59"
  ami_type        = "AL2023_ARM_64_STANDARD"
  capacity_type   = "ON_DEMAND"
  instance_types  = ["t4g.medium"]
  node_role_arn   = aws_iam_role.eks_eks_managed_node_group_default_this.arn
  subnet_ids      = [aws_subnet.private_1.id, aws_subnet.private_0.id]
  launch_template {
    version = "1"
    id      = aws_launch_template.this.id
  }
  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 2
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "default"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
  update_config {
    max_unavailable_percentage = 33
  }
  depends_on = [aws_route_table_association.aws_route_table_association_private_1_private, aws_route.route_private_to_this_ipv4, aws_route_table_association.aws_route_table_association_private_0_private, aws_iam_role_policy_attachment.AmazonEKSWorkerNodePolicy_to_this_attach, aws_iam_role_policy_attachment.AmazonEKS_CNI_Policy_to_this_attach, aws_iam_role_policy_attachment.AmazonEC2ContainerRegistryReadOnly_to_this_attach]
}
