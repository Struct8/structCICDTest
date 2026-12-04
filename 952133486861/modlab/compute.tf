resource "aws_launch_template" "this" {
  name                   = "default-44b1f2852a940140c451d4be94"
  description            = "Custom launch template for default EKS managed node group"
  update_default_version = true
  vpc_security_group_ids = [aws_security_group.node.id]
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
    Name           = "default-44b1f2852a940140c451d4be94"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}
