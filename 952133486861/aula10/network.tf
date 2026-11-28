resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
  tags = {
    Name           = "aula10-dev-vpc"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "database_us-east-2a" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2a"
  cidr_block                          = "10.0.56.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name           = "aula10-dev-database-us-east-2a"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "database_us-east-2b" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2b"
  cidr_block                          = "10.0.57.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name           = "aula10-dev-database-us-east-2b"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "database_us-east-2c" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2c"
  cidr_block                          = "10.0.58.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name           = "aula10-dev-database-us-east-2c"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_subnet" "private_us-east-2a" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2a"
  cidr_block                          = "10.0.0.0/20"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name                                   = "aula10-dev-private-us-east-2a"
    Environment                            = "dev"
    ManagedBy                              = "Terraform"
    Project                                = "aula10"
    "kubernetes.io/cluster/aula10-dev-eks" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
    "kubernetes.io/cluster/main"           = "shared"
    State                                  = "aula10"
    Struct8Creator                         = "rmay struct"
  }
}

resource "aws_subnet" "private_us-east-2b" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2b"
  cidr_block                          = "10.0.16.0/20"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name                                   = "aula10-dev-private-us-east-2b"
    Environment                            = "dev"
    ManagedBy                              = "Terraform"
    Project                                = "aula10"
    "kubernetes.io/cluster/aula10-dev-eks" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
    "kubernetes.io/cluster/main"           = "shared"
    State                                  = "aula10"
    Struct8Creator                         = "rmay struct"
  }
}

resource "aws_subnet" "private_us-east-2c" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2c"
  cidr_block                          = "10.0.32.0/20"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name                                   = "aula10-dev-private-us-east-2c"
    Environment                            = "dev"
    ManagedBy                              = "Terraform"
    Project                                = "aula10"
    "kubernetes.io/cluster/aula10-dev-eks" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
    "kubernetes.io/cluster/main"           = "shared"
    State                                  = "aula10"
    Struct8Creator                         = "rmay struct"
  }
}

resource "aws_subnet" "public_us-east-2a" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2a"
  cidr_block                          = "10.0.48.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name                                   = "aula10-dev-public-us-east-2a"
    Environment                            = "dev"
    ManagedBy                              = "Terraform"
    Project                                = "aula10"
    "kubernetes.io/cluster/aula10-dev-eks" = "shared"
    "kubernetes.io/role/elb"               = "1"
    State                                  = "aula10"
    Struct8Creator                         = "rmay struct"
  }
}

resource "aws_subnet" "public_us-east-2b" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2b"
  cidr_block                          = "10.0.49.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name                                   = "aula10-dev-public-us-east-2b"
    Environment                            = "dev"
    ManagedBy                              = "Terraform"
    Project                                = "aula10"
    "kubernetes.io/cluster/aula10-dev-eks" = "shared"
    "kubernetes.io/role/elb"               = "1"
    State                                  = "aula10"
    Struct8Creator                         = "rmay struct"
  }
}

resource "aws_subnet" "public_us-east-2c" {
  vpc_id                              = aws_vpc.main.id
  availability_zone                   = "us-east-2c"
  cidr_block                          = "10.0.50.0/24"
  map_public_ip_on_launch             = false
  private_dns_hostname_type_on_launch = "ip-name"
  tags = {
    Name                                   = "aula10-dev-public-us-east-2c"
    Environment                            = "dev"
    ManagedBy                              = "Terraform"
    Project                                = "aula10"
    "kubernetes.io/cluster/aula10-dev-eks" = "shared"
    "kubernetes.io/role/elb"               = "1"
    State                                  = "aula10"
    Struct8Creator                         = "rmay struct"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name           = "aula10-dev-igw"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_nat_gateway" "main" {
  allocation_id     = aws_eip.nat.id
  subnet_id         = aws_subnet.public_us-east-2a.id
  availability_mode = "zonal"
  private_ip        = "10.0.48.191"
  tags = {
    Name           = "aula10-dev-nat-us-east-2a"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
  depends_on = [aws_internet_gateway.main]
}

resource "aws_route" "route_private_us-east-2a_to_main_ipv4" {
  nat_gateway_id         = aws_nat_gateway.main.id
  route_table_id         = aws_route_table.private_us-east-2a.id
  destination_cidr_block = "0.0.0.0/0"
}

resource "aws_route" "route_private_us-east-2b_to_main_ipv4" {
  nat_gateway_id         = aws_nat_gateway.main.id
  route_table_id         = aws_route_table.private_us-east-2b.id
  destination_cidr_block = "0.0.0.0/0"
}

resource "aws_route" "route_private_us-east-2c_to_main_ipv4" {
  nat_gateway_id         = aws_nat_gateway.main.id
  route_table_id         = aws_route_table.private_us-east-2c.id
  destination_cidr_block = "0.0.0.0/0"
}

resource "aws_route" "route_public_to_main_ipv4" {
  gateway_id             = aws_internet_gateway.main.id
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
}

resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name           = "aula10-dev-database"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table" "private_us-east-2a" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name           = "aula10-dev-private-us-east-2a"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table" "private_us-east-2b" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name           = "aula10-dev-private-us-east-2b"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table" "private_us-east-2c" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name           = "aula10-dev-private-us-east-2c"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name           = "aula10-dev-public"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_route_table_association" "aws_route_table_association_database_us_east_2a_database" {
  route_table_id = aws_route_table.database.id
  subnet_id      = aws_subnet.database_us-east-2a.id
}

resource "aws_route_table_association" "aws_route_table_association_database_us_east_2b_database" {
  route_table_id = aws_route_table.database.id
  subnet_id      = aws_subnet.database_us-east-2b.id
}

resource "aws_route_table_association" "aws_route_table_association_database_us_east_2c_database" {
  route_table_id = aws_route_table.database.id
  subnet_id      = aws_subnet.database_us-east-2c.id
}

resource "aws_route_table_association" "aws_route_table_association_private_us_east_2a_private_us_east_2a" {
  route_table_id = aws_route_table.private_us-east-2a.id
  subnet_id      = aws_subnet.private_us-east-2a.id
}

resource "aws_route_table_association" "aws_route_table_association_private_us_east_2b_private_us_east_2b" {
  route_table_id = aws_route_table.private_us-east-2b.id
  subnet_id      = aws_subnet.private_us-east-2b.id
}

resource "aws_route_table_association" "aws_route_table_association_private_us_east_2c_private_us_east_2c" {
  route_table_id = aws_route_table.private_us-east-2c.id
  subnet_id      = aws_subnet.private_us-east-2c.id
}

resource "aws_route_table_association" "aws_route_table_association_public_us_east_2a_public" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public_us-east-2a.id
}

resource "aws_route_table_association" "aws_route_table_association_public_us_east_2b_public" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public_us-east-2b.id
}

resource "aws_route_table_association" "aws_route_table_association_public_us_east_2c_public" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public_us-east-2c.id
}

resource "aws_security_group" "rds" {
  name                   = "aula10-dev-rds"
  vpc_id                 = aws_vpc.main.id
  description            = "MariaDB access only from EKS nodes and pods"
  revoke_rules_on_delete = false
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Name           = "aula10-dev-rds"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_security_group_rule" "rule_rds_ingress_tcp_3306" {
  security_group_id        = aws_security_group.rds.id
  source_security_group_id = "sg-01c98c4c957f2cf13"
  description              = "MariaDB from EKS cluster security group"
  from_port                = 3306
  protocol                 = "tcp"
  to_port                  = 3306
  type                     = "ingress"
}

resource "aws_eip" "nat" {
  network_border_group = "us-east-2"
  public_ipv4_pool     = "amazon"
  tags = {
    Name           = "aula10-dev-nat-us-east-2a"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_flow_log" "main" {
  vpc_id               = aws_vpc.main.id
  iam_role_arn         = aws_iam_role.vpc_flow_log.arn
  log_destination      = aws_cloudwatch_log_group.vpc_flow_log.arn
  log_destination_type = "cloud-watch-logs"
  log_format           = "$${version} $${account-id} $${interface-id} $${srcaddr} $${dstaddr} $${srcport} $${dstport} $${protocol} $${packets} $${bytes} $${start} $${end} $${action} $${log-status}"
  traffic_type         = "ALL"
  tags = {
    Name           = "aula10-dev-vpc-flow-log"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}
