resource "aws_sqs_queue" "dlq" {
  name                              = "modlab-dev-app-events-dlq"
  delay_seconds                     = 0
  fifo_queue                        = false
  kms_data_key_reuse_period_seconds = 300
  max_message_size                  = 262144
  message_retention_seconds         = 345600
  receive_wait_time_seconds         = 0
  sqs_managed_sse_enabled           = true
  visibility_timeout_seconds        = 30
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "dlq"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_sqs_queue" "this" {
  name                              = "modlab-dev-app-events"
  delay_seconds                     = 0
  fifo_queue                        = false
  kms_data_key_reuse_period_seconds = 300
  max_message_size                  = 262144
  message_retention_seconds         = 345600
  receive_wait_time_seconds         = 0
  sqs_managed_sse_enabled           = true
  visibility_timeout_seconds        = 30
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "this"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}
