resource "aws_s3_bucket" "this_2" {
  bucket              = "natlab-dev-data-952133486861"
  force_destroy       = true
  object_lock_enabled = false
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    Name           = "natlab-dev-data-952133486861"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
  block_public_acls       = true
  block_public_policy     = true
  bucket                  = aws_s3_bucket.this_2.id
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this_2.id
  versioning_configuration {
    mfa_delete = "Disabled"
    status     = "Enabled"
  }
}
