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