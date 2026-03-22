provider "aws" {
  region = "us-west-1"
}

module "dev_user" {
  source    = "./modules/iam-user"
  user_name = "dev-user"
}

module "prod_user" {
  source    = "./modules/iam-user"
  user_name = "prod-user"
}

output "dev_user_arn" {
  value = module.dev_user.user_arn
}

output "prod_user_arn" {
  value = module.prod_user.user_arn
}
