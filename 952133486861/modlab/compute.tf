resource "aws_launch_template" "this" {
  name                   = "default-a6fbbc1984e87e8beee1eb8997"
  description            = "Custom launch template for default EKS managed node group"
  update_default_version = true
  vpc_security_group_ids = [aws_security_group.node.id, aws_eks_cluster.this.vpc_config[0].cluster_security_group_id]
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
    http_tokens                 = "required"
  }
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name           = "default"
      Environment    = "dev"
      ManagedBy      = "terraform"
      Project        = "modlab"
      State          = "modlab"
      Struct8Creator = "rmay struct"
    }
  }
  tag_specifications {
    resource_type = "network-interface"
    tags = {
      Name = "default"
    }
  }
  tag_specifications {
    resource_type = "volume"
    tags = {
      Name           = "default"
      Environment    = "dev"
      ManagedBy      = "terraform"
      Project        = "modlab"
      State          = "modlab"
      Struct8Creator = "rmay struct"
    }
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "default-a6fbbc1984e87e8beee1eb8997"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}
