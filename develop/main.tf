module "vpc" {
  source = "../modules/vpc"

  env = "dev"

  vpc_cidr  = "10.0.0.0/16"
  sub_count = 3
}

module "security_group" {
  source = "../modules/security_group"

  env = "dev"

  vpc_id = module.vpc.vpc_id
}

module "iam_policy" {
  source = "../modules/iam"
}

module "main_lambdas" {
  source = "../modules/lambdas_main"

  public_subnets_ids        = module.vpc.public_subnets_id
  lambda_security_group_ids = [module.security_group.lambda_sg_id]

  lambda_trust_policy      = module.iam_policy.lambda_trust_policy
  common_lambda_iam_policy = module.iam_policy.common_lambda_policy_data
}
