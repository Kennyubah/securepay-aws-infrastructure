locals {
  project_name = "SecurePay"
  environment  = "AWSCLADPoC"

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
    Owner       = "Kenechukwu Ubah"
  }

  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"

  availability_zone = "eu-central-1a"

  audit_bucket_name = "securepay-audit-${data.aws_caller_identity.current.account_id}-${var.aws_region}"
}
