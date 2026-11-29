resource "aws_launch_template" "eks_node" {
  name                   = "aula10-dev-eks-node-4a433bb8949ff6d3a970727e82"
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
  lifecycle {
    ignore_changes = [update_default_version]
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
    http_tokens                 = "required"
  }
  tag_specifications {
    resource_type = "instance"
    tags = {
      Environment = "dev"
      ManagedBy   = "Terraform"
      Name        = "aula10-dev-eks-node"
      Project     = "aula10"
    }
  }
  tag_specifications {
    resource_type = "volume"
    tags = {
      Environment = "dev"
      ManagedBy   = "Terraform"
      Name        = "aula10-dev-eks-node"
      Project     = "aula10"
    }
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "aula10-dev-eks-node-4a433bb8949ff6d3a970727e82"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}
