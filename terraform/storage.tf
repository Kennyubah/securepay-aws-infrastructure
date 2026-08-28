##############################################################
# Storage and Audit Resources
##############################################################

resource "aws_s3_bucket" "securepay_audit" {
  bucket = local.audit_bucket_name

  tags = merge(local.common_tags, {
    Name    = "SecurePay-Audit"
    Purpose = "AuditLogs"
  })
}

resource "aws_s3_bucket_public_access_block" "securepay_audit" {
  bucket = aws_s3_bucket.securepay_audit.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "securepay_audit" {
  bucket = aws_s3_bucket.securepay_audit.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_versioning" "securepay_audit" {
  bucket = aws_s3_bucket.securepay_audit.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "securepay_audit" {
  bucket = aws_s3_bucket.securepay_audit.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "securepay_audit" {
  bucket = aws_s3_bucket.securepay_audit.id

  rule {
    id     = "retain-audit-evidence"
    status = "Enabled"

    filter {}

    noncurrent_version_expiration {
      noncurrent_days = 90
    }
  }
}

data "aws_iam_policy_document" "securepay_audit_bucket" {
  statement {
    sid    = "AWSCloudTrailAclCheck"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudtrail.amazonaws.com"]
    }

    actions   = ["s3:GetBucketAcl"]
    resources = [aws_s3_bucket.securepay_audit.arn]
  }

  statement {
    sid    = "AWSCloudTrailWrite"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudtrail.amazonaws.com"]
    }

    actions = ["s3:PutObject"]
    resources = [
      "${aws_s3_bucket.securepay_audit.arn}/AWSLogs/${data.aws_caller_identity.current.account_id}/*"
    ]

    condition {
      test     = "StringEquals"
      variable = "s3:x-amz-acl"
      values   = ["bucket-owner-full-control"]
    }
  }
}

resource "aws_s3_bucket_policy" "securepay_audit" {
  bucket = aws_s3_bucket.securepay_audit.id
  policy = data.aws_iam_policy_document.securepay_audit_bucket.json

  depends_on = [aws_s3_bucket_public_access_block.securepay_audit]
}

resource "aws_cloudtrail" "securepay_audit" {
  name                          = "SecurePay-AuditTrail"
  s3_bucket_name                = aws_s3_bucket.securepay_audit.id
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_log_file_validation    = true

  depends_on = [aws_s3_bucket_policy.securepay_audit]

  tags = merge(local.common_tags, {
    Name = "SecurePay-AuditTrail"
  })
}
