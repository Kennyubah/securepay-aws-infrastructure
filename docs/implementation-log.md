## Session 2 – Terraform Bootstrap

### Completed
- Created Terraform project structure
- Configured AWS provider
- Added project variables
- Configured default resource tags
- Successfully initialized Terraform
- Validated Terraform configuration

### Evidence
- terraform init successful
- terraform validate successful
- AWS CLI authentication verified

### Next Steps
- Deploy the application, audit, monitoring, and budget resources with Terraform.

## Session 3 – Secure Workload, Audit, and Observability

### Implemented
- EC2 application server with IMDSv2 enforced and an encrypted gp3 root volume.
- IAM instance profile using Systems Manager and CloudWatch agent permissions; no long-lived access keys are stored on the instance.
- CloudWatch agent bootstrap configuration for Apache access and error logs.
- CloudWatch log group encrypted with a customer-managed KMS key and retained for 30 days.
- CPU alarm with an SNS alert topic.
- Private S3 audit bucket with public access blocked, versioning, lifecycle management, server-side encryption, and an account-scoped CloudTrail policy.
- Multi-region CloudTrail with log-file validation.
- Optional USD 15 monthly budget and alert subscription, activated only after an approved alert email is supplied.

### Deployment note
Do not run `terraform apply` until `budget_alert_email` has been set if budget notifications are required. AWS will send a confirmation message for the SNS email subscription; it must be confirmed before alerts can be delivered.

### AMI storage compatibility
The Amazon Linux 2023 AMI currently selected for `eu-central-1` uses a 30 GiB root snapshot. The EC2 root volume is therefore configured as an encrypted 30 GiB gp3 volume; AWS cannot create a volume that is smaller than its source snapshot.
