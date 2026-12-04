resource "aws_vpc" "this_2" {
  cidr_block           = "10.50.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
  tags = {
    Name           = "natlab-dev"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "private" {
  vpc_id                              = aws_vpc.this_2.id
  availability_zone                   = "us-east-2a"
  cidr_block                          = "10.50.10.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name           = "natlab-dev-private-us-east-2a"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "public" {
  vpc_id                              = aws_vpc.this_2.id
  availability_zone                   = "us-east-2a"
  cidr_block                          = "10.50.0.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name           = "natlab-dev-public-us-east-2a"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_internet_gateway" "this_2" {
  vpc_id = aws_vpc.this_2.id
  tags = {
    Name           = "natlab-dev"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route" "route_private_2_to_nat_instance_this_ipv4" {
  network_interface_id   = aws_instance.nat_instance_this.primary_network_interface_id
  route_table_id         = aws_route_table.private_2.id
  destination_cidr_block = "0.0.0.0/0"
}

resource "aws_route" "route_public_2_to_this_2_ipv4" {
  gateway_id             = aws_internet_gateway.this_2.id
  route_table_id         = aws_route_table.public_2.id
  destination_cidr_block = "0.0.0.0/0"
}

resource "aws_route" "route_public_2_to_this_2_ipv4" {
  gateway_id             = aws_internet_gateway.this_2.id
  route_table_id         = aws_route_table.public_2.id
  destination_cidr_block = "0.0.0.0/0"
  timeouts {
    create = "5m"
  }
}

resource "aws_route" "route_public_2_to_this_2_ipv6" {
  gateway_id                  = aws_internet_gateway.this_2.id
  route_table_id              = aws_route_table.public_2.id
  destination_ipv6_cidr_block = "::/0"
}

resource "aws_route_table" "private_2" {
  vpc_id = aws_vpc.this_2.id
  tags = {
    Name           = "natlab-dev-private-us-east-2a"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table" "public_2" {
  vpc_id = aws_vpc.this_2.id
  tags = {
    Name           = "natlab-dev-public"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table_association" "aws_route_table_association_private_private_2" {
  route_table_id = aws_route_table.private_2.id
  subnet_id      = aws_subnet.private.id
}

resource "aws_route_table_association" "aws_route_table_association_public_public_2" {
  route_table_id = aws_route_table.public_2.id
  subnet_id      = aws_subnet.public.id
}

resource "aws_security_group" "app_instance_this" {
  name                   = "natlab-dev-app-33c7b99300a7e7647f2c543939"
  vpc_id                 = aws_vpc.this_2.id
  description            = "Managed by Terraform"
  revoke_rules_on_delete = false
  tags = {
    Name           = "natlab-dev-app"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_security_group" "nat_instance_this" {
  name                   = "natlab-dev-nat"
  vpc_id                 = aws_vpc.this_2.id
  description            = "NAT instance: forwards traffic from the VPC to the internet"
  revoke_rules_on_delete = false
  tags = {
    Name           = "natlab-dev-nat"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_security_group_rule" "rule_app_instance_this_egress_all_protocols" {
  security_group_id = aws_security_group.app_instance_this.id
  cidr_blocks       = ["0.0.0.0/0"]
  from_port         = 0
  protocol          = "-1"
  to_port           = 0
  type              = "egress"
}

resource "aws_security_group_rule" "rule_nat_instance_this_egress_all_protocols" {
  security_group_id = aws_security_group.nat_instance_this.id
  cidr_blocks       = ["0.0.0.0/0"]
  description       = "Forwarded traffic and the instance own updates"
  from_port         = 0
  protocol          = "-1"
  to_port           = 0
  type              = "egress"
}

resource "aws_security_group_rule" "rule_nat_instance_this_ingress_all_protocols" {
  security_group_id = aws_security_group.nat_instance_this.id
  cidr_blocks       = ["10.50.0.0/16"]
  description       = "Traffic from the VPC to be forwarded"
  from_port         = 0
  protocol          = "-1"
  to_port           = 0
  type              = "ingress"
}
