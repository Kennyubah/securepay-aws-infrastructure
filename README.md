# SecurePay AWS Infrastructure

Infrastructure as Code (IaC) project for the SecurePay Proof of Concept (PoC), developed using Terraform and Amazon Web Services (AWS).

The project demonstrates the deployment of a basic cloud infrastructure environment for a fictional financial technology platform, with emphasis on networking, identity and access management, encryption, monitoring, auditability and cost control.

## Architecture

The implemented PoC includes:

- Amazon VPC
- Public and private subnets
- Internet Gateway
- Route tables
- Security groups
- Amazon EC2 application server
- Encrypted Amazon EBS storage
- IAM role and instance profile
- AWS Systems Manager integration
- Amazon CloudWatch monitoring and logging
- Amazon SNS operational alerts
- AWS CloudTrail
- Encrypted Amazon S3 audit storage
- AWS KMS encryption
- AWS Budget with a USD 1 monthly cost constraint

The PoC uses a single EC2 `t3.micro` instance running Amazon Linux 2023 to host a basic validation web page.

Production-oriented capabilities such as Application Load Balancing, Auto Scaling, NAT Gateway, Site-to-Site VPN, Network Firewall, AWS WAF, advanced DDoS protection, multi-AZ deployment and production backup/disaster recovery are considered as future architectural extensions and are **not deployed as part of the current PoC**.

## Project Structure

```text
securepay-aws-infrastructure/
├── .gitignore
├── docs/
└── terraform/
    ├── .terraform.lock.hcl
    ├── compute.tf
    ├── iam.tf
    ├── locals.tf
    ├── monitoring.tf
    ├── networking.tf
    ├── outputs.tf
    ├── provider.tf
    ├── schema.json
    ├── security.tf
    ├── storage.tf
    ├── user-data.sh
    ├── variables.tf
    └── versions.tf
Requirements

Before deploying the infrastructure, ensure the following are available:

Terraform 1.15.8
An active AWS account
AWS CLI
Configured AWS credentials with sufficient permissions to provision the required resources
Deployment

Navigate to the Terraform directory:

cd terraform

Initialise Terraform:

terraform init

Validate the configuration:

terraform validate

Review the planned infrastructure changes:

terraform plan

Apply the configuration:

terraform apply

To remove the PoC infrastructure:

terraform destroy
Validation

After deployment, the environment can be validated by checking:

VPC and subnet configuration
Route tables and Internet Gateway
EC2 instance status
Security group configuration
IAM role and instance profile
EBS encryption
CloudWatch logs and alarms
SNS alert configuration
CloudTrail and S3 audit configuration
AWS Budget configuration
Accessibility of the SecurePay demonstration web page
Cost Control

The PoC is designed around a strict USD 1 monthly cost constraint.

AWS Budgets is configured to provide a forecasted-cost notification at 80% of the defined budget. The budget provides an alerting mechanism and does not technically prevent AWS charges from exceeding USD 1.

Scope

This repository represents the infrastructure implementation for an academic Proof of Concept. It does not implement the complete SecurePay financial transaction-processing application and should not be interpreted as a production PCI DSS-compliant payment platform.

Technology
Terraform
Amazon Web Services (AWS)
Amazon VPC
Amazon EC2
AWS IAM
AWS KMS
Amazon EBS
Amazon CloudWatch
Amazon SNS
AWS CloudTrail
Amazon S3
AWS Budgets
