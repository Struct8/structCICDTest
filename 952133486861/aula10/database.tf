resource "aws_db_instance" "main" {
  db_name                         = "uptimekuma"
  db_subnet_group_name            = aws_db_subnet_group.subnet_group_main.name
  kms_key_id                      = "arn:aws:kms:us-east-2:952133486861:key/0cf2f529-04d0-4f33-a739-815252b5f35c"
  option_group_name               = "default:mariadb-11-4"
  parameter_group_name            = aws_db_parameter_group.main.name
  allocated_storage               = 20
  availability_zone               = aws_subnet.database_us-east-2c.availability_zone
  backup_retention_period         = 7
  backup_window                   = "07:19-07:49"
  ca_cert_identifier              = "rds-ca-rsa2048-g1"
  copy_tags_to_snapshot           = true
  database_insights_mode          = "standard"
  enabled_cloudwatch_logs_exports = ["error"]
  engine                          = "mariadb"
  engine_version                  = "11.4"
  identifier                      = "aula10-dev-mariadb"
  instance_class                  = "db.t4g.micro"
  maintenance_window              = "mon:08:24-mon:08:54"
  manage_master_user_password     = true
  max_allocated_storage           = 100
  skip_final_snapshot             = true
  storage_encrypted               = true
  storage_type                    = "gp3"
  username                        = "appadmin"
  vpc_security_group_ids          = [aws_security_group.rds.id]
  lifecycle {
    ignore_changes = [manage_master_user_password]
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "aula10-dev-mariadb"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_db_parameter_group" "main" {
  name         = "aula10-dev-mariadb-11-4"
  description  = "MariaDB parameters for aula10-dev"
  family       = "mariadb11.4"
  skip_destroy = false
  lifecycle {
    create_before_destroy = true
  }
  parameter {
    name         = "character_set_server"
    apply_method = "immediate"
    value        = "utf8mb4"
  }
  parameter {
    name         = "collation_server"
    apply_method = "immediate"
    value        = "utf8mb4_unicode_ci"
  }
  parameter {
    name         = "require_secure_transport"
    apply_method = "immediate"
    value        = "1"
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    Name           = "main"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_db_subnet_group" "subnet_group_main" {
  name        = "aula10-dev-db"
  description = "Isolated database subnets for aula10-dev"
  subnet_ids  = [aws_subnet.database_us-east-2c.id, aws_subnet.database_us-east-2a.id, aws_subnet.database_us-east-2b.id]
  tags = {
    Name           = "aula10-dev-db"
    Environment    = "dev"
    ManagedBy      = "Terraform"
    Project        = "aula10"
    State          = "aula10"
    Struct8Creator = "rmay struct"
  }
}
