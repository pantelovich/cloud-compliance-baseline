output "sns_topic_arn" {
  description = "ARN of the SNS topic for compliance alerts"
  value       = aws_sns_topic.alerts.arn
}

output "config_logs_bucket" {
  description = "S3 bucket name for AWS Config logs"
  value       = aws_s3_bucket.config_logs.bucket
}

output "config_recorder_name" {
  description = "Name of the AWS Config recorder"
  value       = aws_config_configuration_recorder.recorder.name
}

output "security_hub_enabled" {
  description = "Whether Security Hub is enabled"
  value       = true
}

output "config_rules" {
  description = "List of AWS Config rules created"
  value = [
    aws_config_config_rule.s3_public_read.name,
    aws_config_config_rule.s3_public_write.name,
    aws_config_config_rule.ebs_encrypted.name,
    aws_config_config_rule.restricted_ssh.name,
    aws_config_config_rule.root_mfa.name,
    aws_config_config_rule.iam_root_access_key.name
  ]
}

output "deployment_instructions" {
  description = "Instructions for completing the deployment"
  value = var.alert_email != "" ? "Email subscription created. Check your email to confirm subscription to ${aws_sns_topic.alerts.arn}" : "To receive alerts, manually subscribe to the SNS topic: ${aws_sns_topic.alerts.arn}"
}
