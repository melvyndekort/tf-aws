# Email AWS Account
#
# Dedicated subaccount for the new self-hosted family email platform
# replacing the Cloudflare Email Routing + Gmail "Send mail as" setup
# (removed by Google, Jan 2027). Hosts SES receiving/sending, S3, SNS/SQS
# and the delivery Lambda for mdekort.nl. See
# Tech/Homelab/planning/family-email-architecture.md for the full design.
module "email" {
  source = "../modules/subaccount"

  account_name = "email"
  email        = "aws+email@mdekort.nl"

  tags = {
    Purpose     = "Family Email Platform"
    Environment = "Production"
    ManagedBy   = "Terraform"
  }
}

output "email_account_id" {
  description = "Email AWS account ID"
  value       = module.email.account_id
}
