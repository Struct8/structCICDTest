resource "aws_sqs_queue" "app_jobs" {
  name                              = "modlab-dev-app-jobs"
  delay_seconds                     = 0
  fifo_queue                        = false
  kms_data_key_reuse_period_seconds = 300
  max_message_size                  = 262144
  message_retention_seconds         = 345600
  receive_wait_time_seconds         = 0
  sqs_managed_sse_enabled           = true
  visibility_timeout_seconds        = 30
  tags = {
    Name           = "app_jobs"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

data "aws_iam_policy_document" "aws_sqs_queue_policy_app_jobs_st_modlab_doc" {
  statement {
    sid    = "AllowAppjobs"
    effect = "Allow"
    principals {
      identifiers = [aws_iam_role.app_irsa_this.arn]
      type        = "AWS"
    }
    actions   = ["sqs:ChangeMessageVisibility", "sqs:DeleteMessage", "sqs:GetQueueAttributes", "sqs:GetQueueUrl", "sqs:ReceiveMessage", "sqs:SendMessage"]
    resources = [aws_sqs_queue.app_jobs.arn]
  }
}

resource "aws_sqs_queue_policy" "aws_sqs_queue_policy_app_jobs_st_modlab" {
  policy    = data.aws_iam_policy_document.aws_sqs_queue_policy_app_jobs_st_modlab_doc.json
  queue_url = aws_sqs_queue.app_jobs.id
}
