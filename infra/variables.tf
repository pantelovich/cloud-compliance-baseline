variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "eu-west-1"
}

variable "alert_email" {
  description = "Email address to receive compliance alerts (optional)"
  type        = string
  default     = ""
}

variable "project_name" {
  description = "Name of the project for resource tagging"
  type        = string
  default     = "cloud-compliance-baseline"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "prod"
}
