resource "aws_db_instance" "this" {
  db_name                     = "app"
  db_subnet_group_name        = aws_db_subnet_group.subnet_group_this.name
  kms_key_id                  = "arn:aws:kms:us-east-2:952133486861:key/0cf2f529-04d0-4f33-a739-815252b5f35c"
  option_group_name           = "default:postgres-17"
  parameter_group_name        = aws_db_parameter_group.this.name
  allocated_storage           = 20
  availability_zone           = aws_subnet.database_1.availability_zone
  backup_retention_period     = 1
  backup_window               = "03:23-03:53"
  ca_cert_identifier          = "rds-ca-rsa2048-g1"
  copy_tags_to_snapshot       = true
  database_insights_mode      = "standard"
  engine                      = "postgres"
  engine_version              = "17"
  identifier                  = "modlab-dev-pg"
  instance_class              = "db.t4g.micro"
  maintenance_window          = "wed:10:04-wed:10:34"
  manage_master_user_password = true
  port                        = 5432
  skip_final_snapshot         = true
  storage_encrypted           = true
  storage_type                = "gp3"
  username                    = "app_admin"
  vpc_security_group_ids      = [aws_security_group.this.id]
  lifecycle {
    ignore_changes = [manage_master_user_password]
  }
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-pg"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_db_parameter_group" "this" {
  description  = "modlab-dev-pg parameter group"
  family       = "postgres17"
  name_prefix  = "modlab-dev-pg-"
  skip_destroy = false
  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name           = "modlab-dev-pg"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_db_subnet_group" "subnet_group_this" {
  name        = "modlab-dev"
  description = "Database subnet group for modlab-dev"
  subnet_ids  = [aws_subnet.database_1.id, aws_subnet.database_0.id]
  tags = {
    Name           = "modlab-dev"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}
