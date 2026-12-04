resource "aws_iam_policy" "app_s3" {
  name        = "modlab-dev-app-s3"
  description = "Read and write access of the application to its bucket"
  policy = <<EOF
{"Statement":[{"Action":"s3:ListBucket","Effect":"Allow","Resource":"${aws_s3_bucket.this.arn}","Sid":"ListBucket"},{"Action":["s3:PutObject","s3:GetObject","s3:DeleteObject"],"Effect":"Allow","Resource":"${aws_s3_bucket.this.arn}/*","Sid":"ReadWriteObjects"}],"Version":"2012-10-17"}
  EOF
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-app-s3"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_policy" "cluster_encryption" {
  name        = "modlab-dev-eks-cluster-ClusterEncryption13ba305177bd62cb3079ef4ce2"
  description = "Cluster encryption policy to allow cluster role to utilize CMK provided"
  policy = <<EOF
{"Statement":[{"Action":["kms:Encrypt","kms:Decrypt","kms:ListGrants","kms:DescribeKey"],"Effect":"Allow","Resource":"${aws_kms_key.this.arn}"}],"Version":"2012-10-17"}
  EOF
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-eks-cluster-ClusterEncryption13ba305177bd62cb3079ef4ce2"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

data "aws_iam_policy_document" "kubernetes_deployment_v1_app_app_st_modlab_doc" {
  statement {
    sid       = "AllowBucketLevelActions"
    effect    = "Allow"
    actions   = ["s3:GetBucketLocation", "s3:ListBucket"]
    resources = [aws_s3_bucket.this.arn]
  }
  statement {
    sid       = "AllowObjectCRUD"
    effect    = "Allow"
    actions   = ["s3:DeleteObject", "s3:GetObject", "s3:PutObject"]
    resources = ["${aws_s3_bucket.this.arn}/*"]
  }
}

resource "aws_iam_policy" "kubernetes_deployment_v1_app_app_st_modlab" {
  name        = "kubernetes_deployment_v1_app_app_st_modlab"
  description = "Access Policy for app"
  policy      = data.aws_iam_policy_document.kubernetes_deployment_v1_app_app_st_modlab_doc.json
}

resource "aws_iam_policy" "this" {
  name        = "External_Secrets"
  description = "Provides permissions to for External Secrets to retrieve secrets from AWS SSM and AWS Secrets Manager"
  policy = <<EOF
{"Statement":[{"Action":"ssm:DescribeParameters","Effect":"Allow","Resource":"*"},{"Action":["secretsmanager:ListSecrets","secretsmanager:BatchGetSecretValue"],"Effect":"Allow","Resource":"*"},{"Action":["secretsmanager:ListSecretVersionIds","secretsmanager:GetSecretValue","secretsmanager:GetResourcePolicy","secretsmanager:DescribeSecret"],"Effect":"Allow","Resource":"${aws_db_instance.this.master_user_secret[0].secret_arn}"}],"Version":"2012-10-17"}
  EOF
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "External_Secrets"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "app_irsa_this" {
  name                  = "modlab-dev-app"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRoleWithWebIdentity\",\"Condition\":{\"StringEquals\":{\"oidc.eks.us-east-2.amazonaws.com/id/27C10BECE1F51544E7F143EB5247EDF5:aud\":\"sts.amazonaws.com\",\"oidc.eks.us-east-2.amazonaws.com/id/27C10BECE1F51544E7F143EB5247EDF5:sub\":\"system:serviceaccount:app:app-sa\"}},\"Effect\":\"Allow\",\"Principal\":{\"Federated\":\"arn:aws:iam::952133486861:oidc-provider/oidc.eks.us-east-2.amazonaws.com/id/27C10BECE1F51544E7F143EB5247EDF5\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = true
  max_session_duration  = 3600
  path                  = "/"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "app_irsa_this"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "eks_eks_managed_node_group_default_this" {
  name                  = "default-eks-node-group-06f5f758f7e82933f8583fd2d3"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"},\"Sid\":\"EKSNodeAssumeRole\"}],\"Version\":\"2012-10-17\"}"
  description           = "EKS managed node group IAM role"
  force_detach_policies = true
  max_session_duration  = 3600
  path                  = "/"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "eks_eks_managed_node_group_default_this"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "eks_this" {
  name                  = "modlab-dev-eks-cluster-38162b23e45578eeb9866a8fb2"
  assume_role_policy    = "{\"Statement\":[{\"Action\":[\"sts:TagSession\",\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"eks.amazonaws.com\"},\"Sid\":\"EKSClusterAssumeRole\"}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = true
  max_session_duration  = 3600
  path                  = "/"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "eks_this"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "external_secrets_irsa_this" {
  name                  = "modlab-dev-external-secrets"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRoleWithWebIdentity\",\"Condition\":{\"StringEquals\":{\"oidc.eks.us-east-2.amazonaws.com/id/27C10BECE1F51544E7F143EB5247EDF5:aud\":\"sts.amazonaws.com\",\"oidc.eks.us-east-2.amazonaws.com/id/27C10BECE1F51544E7F143EB5247EDF5:sub\":\"system:serviceaccount:external-secrets:external-secrets\"}},\"Effect\":\"Allow\",\"Principal\":{\"Federated\":\"arn:aws:iam::952133486861:oidc-provider/oidc.eks.us-east-2.amazonaws.com/id/27C10BECE1F51544E7F143EB5247EDF5\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = true
  max_session_duration  = 3600
  path                  = "/"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "external_secrets_irsa_this"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role_policy_attachment" "AmazonEC2ContainerRegistryReadOnly_to_this_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
  role       = aws_iam_role.eks_eks_managed_node_group_default_this.name
}

resource "aws_iam_role_policy_attachment" "AmazonEKSClusterPolicy_to_this_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.eks_this.name
}

resource "aws_iam_role_policy_attachment" "AmazonEKSWorkerNodePolicy_to_this_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  role       = aws_iam_role.eks_eks_managed_node_group_default_this.name
}

resource "aws_iam_role_policy_attachment" "AmazonEKS_CNI_Policy_to_this_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.eks_eks_managed_node_group_default_this.name
}

resource "aws_iam_role_policy_attachment" "app_s3_to_app_irsa_this_attach" {
  policy_arn = aws_iam_policy.app_s3.arn
  role       = aws_iam_role.app_irsa_this.name
}

resource "aws_iam_role_policy_attachment" "cluster_encryption_to_eks_this_attach" {
  policy_arn = aws_iam_policy.cluster_encryption.arn
  role       = aws_iam_role.eks_this.name
}

resource "aws_iam_role_policy_attachment" "kubernetes_deployment_v1_app_app_st_modlab_attach" {
  policy_arn = aws_iam_policy.kubernetes_deployment_v1_app_app_st_modlab.arn
  role       = aws_iam_role.app_irsa_this.name
}

resource "aws_iam_role_policy_attachment" "this_to_external_secrets_irsa_this_attach" {
  policy_arn = aws_iam_policy.this.arn
  role       = aws_iam_role.external_secrets_irsa_this.name
}

resource "aws_kms_alias" "this" {
  name          = "alias/eks/modlab-dev-eks"
  target_key_id = aws_kms_key.this.key_id
}

resource "aws_kms_key" "this" {
  bypass_policy_lockout_safety_check = false
  customer_master_key_spec           = "SYMMETRIC_DEFAULT"
  description                        = "modlab-dev-eks cluster encryption key"
  enable_key_rotation                = true
  is_enabled                         = true
  key_usage                          = "ENCRYPT_DECRYPT"
  multi_region                       = false
  policy                             = "{\"Statement\":[{\"Action\":\"kms:*\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::952133486861:root\"},\"Resource\":\"*\",\"Sid\":\"Default\"},{\"Action\":[\"kms:Update*\",\"kms:UntagResource\",\"kms:TagResource\",\"kms:ScheduleKeyDeletion\",\"kms:Revoke*\",\"kms:ReplicateKey\",\"kms:Put*\",\"kms:List*\",\"kms:ImportKeyMaterial\",\"kms:Get*\",\"kms:Enable*\",\"kms:Disable*\",\"kms:Describe*\",\"kms:Delete*\",\"kms:Create*\",\"kms:CancelKeyDeletion\"],\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::952133486861:user/CloudMan\"},\"Resource\":\"*\",\"Sid\":\"KeyAdministration\"},{\"Action\":[\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\",\"kms:Encrypt\",\"kms:DescribeKey\",\"kms:Decrypt\"],\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::952133486861:role/modlab-dev-eks-cluster-38162b23e45578eeb9866a8fb2\"},\"Resource\":\"*\",\"Sid\":\"KeyUsage\"}],\"Version\":\"2012-10-17\"}"
  rotation_period_in_days            = 365
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "this"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}
