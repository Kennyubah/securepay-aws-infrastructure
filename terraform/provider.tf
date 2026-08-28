provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "SecurePay"
      Environment = "PoC"
      ManagedBy   = "Terraform"
      Owner       = "Kenechukwu Ubah"
    }
  }
}

data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}
