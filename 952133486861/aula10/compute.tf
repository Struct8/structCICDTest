resource "aws_launch_template" "eks_node" {
  name                   = "aula10-dev-eks-node-ccd8016501c444f999f04cbe9b"
  description            = "EKS managed node group aula10-dev-eks (ARM64)"
  update_default_version = true
  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      delete_on_termination = true
      encrypted             = true
      volume_size           = 30
      volume_type           = "gp3"
    }
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
    http_tokens                 = "required"
  }
  tag_specifications {
    resource_type = "instance"
    tags = {
      Environment    = "dev"
      ManagedBy      = "Terraform"
      Name           = "aula10-dev-eks-arm64"
      Project        = "aula10"
      State          = "aula10"
      Struct8Creator = "rmay struct"
    }
  }
  tag_specifications {
    resource_type = "volume"
    tags = {
      Environment    = "dev"
      ManagedBy      = "Terraform"
      Name           = "aula10-dev-eks-arm64"
      Project        = "aula10"
      State          = "aula10"
      Struct8Creator = "rmay struct"
    }
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "aula10-dev-eks-node-ccd8016501c444f999f04cbe9b"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}
