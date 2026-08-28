variable "aws_region" {
  description = "AWS Region for the SecurePay infrastructure"
  type        = string
  default     = "eu-central-1"
}
variable "admin_ip" {
  description = "Public IP address allowed to SSH into the EC2 instance"
  type        = string
}
variable "public_key_path" {
  description = "Path to the administrator's public SSH key"
  type        = string
}

variable "budget_alert_email" {
  description = "Optional email address for AWS Budget alerts. Leave null until an approved recipient is available."
  type        = string
  default     = null
  nullable    = true
}
