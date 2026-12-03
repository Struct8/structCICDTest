resource "aws_vpc" "this" {
  cidr_block           = "10.40.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "database_0" {
  vpc_id                              = aws_vpc.this.id
  availability_zone                   = "us-east-2a"
  cidr_block                          = "10.40.52.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-db-us-east-2a"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "database_1" {
  vpc_id                              = aws_vpc.this.id
  availability_zone                   = "us-east-2b"
  cidr_block                          = "10.40.53.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-db-us-east-2b"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "private_0" {
  vpc_id                              = aws_vpc.this.id
  availability_zone                   = "us-east-2a"
  cidr_block                          = "10.40.0.0/20"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Environment                       = "dev"
    ManagedBy                         = "terraform"
    Project                           = "modlab"
    "kubernetes.io/role/internal-elb" = "1"
    "kubernetes.io/cluster/this"      = "shared"
    Name                              = "modlab-dev-private-us-east-2a"
    State                             = "modlab"
    Struct8Creator                    = "rmay struct"
  }
}

resource "aws_subnet" "private_1" {
  vpc_id                              = aws_vpc.this.id
  availability_zone                   = "us-east-2b"
  cidr_block                          = "10.40.16.0/20"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Environment                       = "dev"
    ManagedBy                         = "terraform"
    Project                           = "modlab"
    "kubernetes.io/role/internal-elb" = "1"
    "kubernetes.io/cluster/this"      = "shared"
    Name                              = "modlab-dev-private-us-east-2b"
    State                             = "modlab"
    Struct8Creator                    = "rmay struct"
  }
}

resource "aws_subnet" "public_0" {
  vpc_id                              = aws_vpc.this.id
  availability_zone                   = "us-east-2a"
  cidr_block                          = "10.40.48.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Environment              = "dev"
    ManagedBy                = "terraform"
    Project                  = "modlab"
    "kubernetes.io/role/elb" = "1"
    Name                     = "modlab-dev-public-us-east-2a"
    State                    = "modlab"
    Struct8Creator           = "rmay struct"
  }
}

resource "aws_subnet" "public_1" {
  vpc_id                              = aws_vpc.this.id
  availability_zone                   = "us-east-2b"
  cidr_block                          = "10.40.49.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Environment              = "dev"
    ManagedBy                = "terraform"
    Project                  = "modlab"
    "kubernetes.io/role/elb" = "1"
    Name                     = "modlab-dev-public-us-east-2b"
    State                    = "modlab"
    Struct8Creator           = "rmay struct"
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_nat_gateway" "this" {
  allocation_id     = aws_eip.nat_2.id
  subnet_id         = aws_subnet.public_0.id
  availability_mode = "zonal"
  private_ip        = "10.40.48.40"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-us-east-2a"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
  depends_on = [aws_internet_gateway.this]
}

resource "aws_route" "route_private_to_this_ipv4" {
  nat_gateway_id         = aws_nat_gateway.this.id
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  timeouts {
    create = "5m"
  }
}

resource "aws_route" "route_public_2_to_this_ipv4" {
  gateway_id             = aws_internet_gateway.this.id
  route_table_id         = aws_route_table.public_2.id
  destination_cidr_block = "0.0.0.0/0"
  timeouts {
    create = "5m"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-private"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table" "public_2" {
  vpc_id = aws_vpc.this.id
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-public"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table_association" "aws_route_table_association_database_0_private" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.database_0.id
}

resource "aws_route_table_association" "aws_route_table_association_database_1_private" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.database_1.id
}

resource "aws_route_table_association" "aws_route_table_association_private_0_private" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.private_0.id
}

resource "aws_route_table_association" "aws_route_table_association_private_1_private" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.private_1.id
}

resource "aws_route_table_association" "aws_route_table_association_public_0_public_2" {
  route_table_id = aws_route_table.public_2.id
  subnet_id      = aws_subnet.public_0.id
}

resource "aws_route_table_association" "aws_route_table_association_public_1_public_2" {
  route_table_id = aws_route_table.public_2.id
  subnet_id      = aws_subnet.public_1.id
}

resource "aws_security_group" "cluster" {
  name                   = "modlab-dev-eks-cluster-a542ba2622601708df3aad8fbb"
  vpc_id                 = aws_vpc.this.id
  description            = "EKS cluster security group"
  revoke_rules_on_delete = false
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-eks-cluster"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_security_group" "node" {
  name                   = "modlab-dev-eks-node-09a443f108180df0eafd1d2dd4"
  vpc_id                 = aws_vpc.this.id
  description            = "EKS node shared security group"
  revoke_rules_on_delete = false
  tags = {
    Environment                            = "dev"
    ManagedBy                              = "terraform"
    Name                                   = "modlab-dev-eks-node"
    Project                                = "modlab"
    "kubernetes.io/cluster/modlab-dev-eks" = "owned"
    State                                  = "modlab"
    Struct8Creator                         = "rmay struct"
  }
}

resource "aws_security_group" "this" {
  name                   = "modlab-dev-rds-6c5d4a5a2c3bf9ea6dbe0b5bbb"
  vpc_id                 = aws_vpc.this.id
  description            = "PostgreSQL access from the EKS nodes"
  revoke_rules_on_delete = false
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "this"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_security_group_rule" "cluster" {
  security_group_id        = aws_security_group.cluster.id
  source_security_group_id = aws_security_group.node.id
  description              = "Node groups to cluster API"
  from_port                = 443
  protocol                 = "tcp"
  to_port                  = 443
  type                     = "ingress"
}

resource "aws_security_group_rule" "node_ingress_cluster_10251_webhook" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.cluster.id
  description              = "Cluster API to node 10251/tcp webhook"
  from_port                = 10251
  protocol                 = "tcp"
  to_port                  = 10251
  type                     = "ingress"
}

resource "aws_security_group_rule" "node_ingress_cluster_443" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.cluster.id
  description              = "Cluster API to node groups"
  from_port                = 443
  protocol                 = "tcp"
  to_port                  = 443
  type                     = "ingress"
}

resource "aws_security_group_rule" "node_ingress_cluster_4443_webhook" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.cluster.id
  description              = "Cluster API to node 4443/tcp webhook"
  from_port                = 4443
  protocol                 = "tcp"
  to_port                  = 4443
  type                     = "ingress"
}

resource "aws_security_group_rule" "node_ingress_cluster_6443_webhook" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.cluster.id
  description              = "Cluster API to node 6443/tcp webhook"
  from_port                = 6443
  protocol                 = "tcp"
  to_port                  = 6443
  type                     = "ingress"
}

resource "aws_security_group_rule" "node_ingress_cluster_8443_webhook" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.cluster.id
  description              = "Cluster API to node 8443/tcp webhook"
  from_port                = 8443
  protocol                 = "tcp"
  to_port                  = 8443
  type                     = "ingress"
}

resource "aws_security_group_rule" "node_ingress_cluster_9443_webhook" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.cluster.id
  description              = "Cluster API to node 9443/tcp webhook"
  from_port                = 9443
  protocol                 = "tcp"
  to_port                  = 9443
  type                     = "ingress"
}

resource "aws_security_group_rule" "node_ingress_cluster_app_http" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.cluster.id
  description              = "Control plane to the app pods (Service proxy)"
  from_port                = 8080
  protocol                 = "tcp"
  to_port                  = 8080
  type                     = "ingress"
}

resource "aws_security_group_rule" "node_ingress_cluster_kubelet" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.cluster.id
  description              = "Cluster API to node kubelets"
  from_port                = 10250
  protocol                 = "tcp"
  to_port                  = 10250
  type                     = "ingress"
}

resource "aws_security_group_rule" "rule_node_egress_all_protocols" {
  security_group_id = aws_security_group.node.id
  cidr_blocks       = ["0.0.0.0/0"]
  description       = "Allow all egress"
  from_port         = 0
  protocol          = "-1"
  to_port           = 0
  type              = "egress"
}

resource "aws_security_group_rule" "rule_node_ingress_tcp_1025_65535" {
  security_group_id = aws_security_group.node.id
  description       = "Node to node ingress on ephemeral ports"
  from_port         = 1025
  protocol          = "tcp"
  self              = true
  to_port           = 65535
  type              = "ingress"
}

resource "aws_security_group_rule" "rule_node_ingress_tcp_53" {
  security_group_id = aws_security_group.node.id
  description       = "Node to node CoreDNS"
  from_port         = 53
  protocol          = "tcp"
  self              = true
  to_port           = 53
  type              = "ingress"
}

resource "aws_security_group_rule" "rule_node_ingress_udp_53" {
  security_group_id = aws_security_group.node.id
  description       = "Node to node CoreDNS UDP"
  from_port         = 53
  protocol          = "udp"
  self              = true
  to_port           = 53
  type              = "ingress"
}

resource "aws_security_group_rule" "rule_this_ingress_cluster_to_node_dns_tcp" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  description              = "Allow Control Plane to DNS pods (TCP)"
  from_port                = 53
  protocol                 = "tcp"
  to_port                  = 53
  type                     = "ingress"
}

resource "aws_security_group_rule" "rule_this_ingress_cluster_to_node_dns_udp" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  description              = "Allow Control Plane to DNS pods (UDP)"
  from_port                = 53
  protocol                 = "udp"
  to_port                  = 53
  type                     = "ingress"
}

resource "aws_security_group_rule" "rule_this_ingress_cluster_to_node_kubelet" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  description              = "Allow Control Plane to Kubelet (logs/exec)"
  from_port                = 10250
  protocol                 = "tcp"
  to_port                  = 10250
  type                     = "ingress"
}

resource "aws_security_group_rule" "rule_this_ingress_cluster_to_node_webhooks" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  description              = "Allow Control Plane to Node Webhooks (LB Controller, etc)"
  from_port                = 9443
  protocol                 = "tcp"
  to_port                  = 9443
  type                     = "ingress"
}

resource "aws_security_group_rule" "rule_this_ingress_node_to_node_all" {
  security_group_id        = aws_security_group.node.id
  source_security_group_id = aws_security_group.node.id
  description              = "Allow Nodes to communicate with each other"
  from_port                = 0
  protocol                 = "-1"
  to_port                  = 0
  type                     = "ingress"
}

resource "aws_security_group_rule" "this" {
  security_group_id        = aws_security_group.this.id
  source_security_group_id = aws_security_group.node.id
  description              = "PostgreSQL from the EKS nodes"
  from_port                = 5432
  protocol                 = "tcp"
  to_port                  = 5432
  type                     = "ingress"
}

resource "aws_eip" "nat_2" {
  network_border_group = "us-east-2"
  public_ipv4_pool     = "amazon"
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-us-east-2a"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}
