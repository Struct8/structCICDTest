resource "aws_s3_bucket" "this" {
  bucket              = "modlab-dev-app-952133486861"
  force_destroy       = true
  object_lock_enabled = false
  tags = {
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "modlab"
    Name           = "modlab-dev-app-952133486861"
    State          = "modlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "this_lifecycle" {
  bucket = aws_s3_bucket.this.id
  rule {
    id     = "abort-incomplete-uploads"
    status = "Enabled"
    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
  rule {
    id     = "expire-noncurrent-versions"
    status = "Enabled"
    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
  block_public_acls       = true
  block_public_policy     = true
  bucket                  = aws_s3_bucket.this.id
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id
  versioning_configuration {
    mfa_delete = "Disabled"
    status     = "Enabled"
  }
}
