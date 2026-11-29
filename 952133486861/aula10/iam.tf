resource "aws_iam_role" "eks_cluster" {
  name                  = "aula10-dev-eks-cluster"
  assume_role_policy    = "{\"Statement\":[{\"Action\":[\"sts:TagSession\",\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"eks.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = false
  max_session_duration  = 3600
  path                  = "/"
  inline_policy {
    name = "kms-secrets-encryption"
    policy = jsonencode({
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ListGrants"
      ],
      "Resource": [
        "${aws_kms_key.eks.arn}"
      ],
      "Sid": "AllowEks"
    }
  ]
})
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "eks_cluster"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "eks_node" {
  name                  = "aula10-dev-eks-node"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = false
  max_session_duration  = 3600
  path                  = "/"
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "eks_node"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "external_secrets" {
  name                  = "aula10-dev-eks-external-secrets"
  assume_role_policy    = "{\"Statement\":[{\"Action\":[\"sts:TagSession\",\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"pods.eks.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = false
  max_session_duration  = 3600
  path                  = "/"
  inline_policy {
    name   = "read-rds-master-secret"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"secretsmanager:ListSecretVersionIds\",\"secretsmanager:GetSecretValue\",\"secretsmanager:GetResourcePolicy\",\"secretsmanager:DescribeSecret\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:secretsmanager:us-east-2:952133486861:secret:rds!db-e9e49746-00c1-4cb7-8d65-bb26e4e8a161-5vzfpz\"}]}"
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "external_secrets"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "vpc_flow_log" {
  name                  = "aula10-dev-vpc-flow-log"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Condition\":{\"StringEquals\":{\"aws:SourceAccount\":\"952133486861\"}},\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"vpc-flow-logs.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = false
  max_session_duration  = 3600
  path                  = "/"
  inline_policy {
    name = "write-vpc-flow-logs"
    policy = jsonencode({
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogStream",
        "logs:DescribeLogStreams",
        "logs:PutLogEvents"
      ],
      "Resource": [
        "${aws_cloudwatch_log_group.vpc_flow_log.arn}:*"
      ],
      "Sid": "AllowVpcflowlog"
    }
  ]
})
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "vpc_flow_log"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role_policy_attachment" "AmazonEC2ContainerRegistryPullOnly_to_main_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly"
  role       = aws_iam_role.eks_node.name
}

resource "aws_iam_role_policy_attachment" "AmazonEC2ContainerRegistryReadOnly_to_main_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
  role       = aws_iam_role.eks_node.name
}

resource "aws_iam_role_policy_attachment" "AmazonEKSClusterPolicy_to_main_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.eks_cluster.name
}

resource "aws_iam_role_policy_attachment" "AmazonEKSWorkerNodePolicy_to_main_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  role       = aws_iam_role.eks_node.name
}

resource "aws_iam_role_policy_attachment" "AmazonEKS_CNI_Policy_to_main_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.eks_node.name
}

resource "aws_kms_alias" "eks" {
  name          = "alias/aula10-dev-eks"
  target_key_id = aws_kms_key.eks.key_id
}

resource "aws_kms_key" "eks" {
  bypass_policy_lockout_safety_check = false
  customer_master_key_spec           = "SYMMETRIC_DEFAULT"
  deletion_window_in_days            = 7
  description                        = "Envelope encryption of Kubernetes secrets for aula10-dev-eks"
  enable_key_rotation                = true
  is_enabled                         = true
  key_usage                          = "ENCRYPT_DECRYPT"
  multi_region                       = false
  policy                             = "{\"Id\":\"key-default-1\",\"Statement\":[{\"Action\":\"kms:*\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::952133486861:root\"},\"Resource\":\"*\",\"Sid\":\"Enable IAM User Permissions\"}],\"Version\":\"2012-10-17\"}"
  rotation_period_in_days            = 365
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "eks"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}
