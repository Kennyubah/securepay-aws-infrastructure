##############################################################
# Monitoring and Cost Management Resources
##############################################################

data "aws_iam_policy_document" "cloudwatch_logs_key" {
  statement {
    sid    = "EnableRootAccountPermissions"
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:root"]
    }

    actions   = ["kms:*"]
    resources = ["*"]
  }

  statement {
    sid    = "AllowCloudWatchLogsUseOfKey"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["logs.${var.aws_region}.amazonaws.com"]
    }

    actions = [
      "kms:Encrypt",
      "kms:Decrypt",
      "kms:ReEncrypt*",
      "kms:GenerateDataKey*",
      "kms:DescribeKey"
    ]
    resources = ["*"]

    condition {
      test     = "ArnEquals"
      variable = "kms:EncryptionContext:aws:logs:arn"
      values   = ["arn:${data.aws_partition.current.partition}:logs:${var.aws_region}:${data.aws_caller_identity.current.account_id}:log-group:/securepay/application"]
    }
  }
}

resource "aws_kms_key" "cloudwatch_logs" {
  description             = "Encrypts SecurePay CloudWatch Logs at rest"
  deletion_window_in_days = 7
  enable_key_rotation     = true
  policy                  = data.aws_iam_policy_document.cloudwatch_logs_key.json

  tags = merge(local.common_tags, {
    Name    = "SecurePay-CloudWatchLogs-KMS"
    Purpose = "LogEncryption"
  })
}

resource "aws_kms_alias" "cloudwatch_logs" {
  name          = "alias/securepay-cloudwatch-logs"
  target_key_id = aws_kms_key.cloudwatch_logs.key_id
}

resource "aws_cloudwatch_log_group" "securepay_application" {
  name              = "/securepay/application"
  retention_in_days = 30
  kms_key_id        = aws_kms_key.cloudwatch_logs.arn

  tags = merge(local.common_tags, {
    Name = "SecurePay-ApplicationLogs"
  })
}

resource "aws_sns_topic" "securepay_alerts" {
  name              = "SecurePay-Alerts"
  kms_master_key_id = "alias/aws/sns"

  tags = merge(local.common_tags, {
    Name = "SecurePay-Alerts"
  })
}

resource "aws_sns_topic_subscription" "budget_alerts" {
  count = var.budget_alert_email == null ? 0 : 1

  topic_arn = aws_sns_topic.securepay_alerts.arn
  protocol  = "email"
  endpoint  = var.budget_alert_email
}

resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "SecurePay-HighCPU"
  alarm_description   = "EC2 CPU usage has exceeded 80 percent for 15 minutes."
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 3
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "notBreaching"

  dimensions = {
    InstanceId = aws_instance.securepay_app_server.id
  }

  alarm_actions = [aws_sns_topic.securepay_alerts.arn]
  ok_actions    = [aws_sns_topic.securepay_alerts.arn]

  tags = merge(local.common_tags, {
    Name = "SecurePay-HighCPU"
  })
}

resource "aws_budgets_budget" "monthly" {
  count = var.budget_alert_email == null ? 0 : 1

  name         = "SecurePay-Monthly-PoC"
  budget_type  = "COST"
  limit_amount = "15"
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  cost_filter {
    name   = "TagKeyValue"
    values = ["Project$SecurePay"]
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.budget_alert_email]
  }
}
