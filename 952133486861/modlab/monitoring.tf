resource "aws_cloudwatch_log_group" "this" {
  name              = "/aws/eks/modlab-dev-eks/cluster"
  log_group_class   = "STANDARD"
  retention_in_days = 90
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "/aws/eks/modlab-dev-eks/cluster"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_cloudwatch_metric_alarm" "db_cpu_high" {
  alarm_name          = "db_cpu_high"
  metric_name         = "CPUUtilization"
  alarm_description   = "CPU of the modlab RDS instance above 80% for 15 minutes"
  comparison_operator = "GreaterThanThreshold"
  datapoints_to_alarm = 3
  evaluation_periods  = 3
  namespace           = "AWS/RDS"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  dimensions = {
    DBInstanceIdentifier = aws_db_instance.this.identifier
  }
  tags = {
    Name           = "db_cpu_high"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}
