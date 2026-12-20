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
