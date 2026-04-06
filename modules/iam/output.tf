output "common_lambda_policy_data" {
  value = data.aws_iam_policy_document.common_lambda_policy.json
}

output "lambda_trust_policy" {
  value = data.aws_iam_policy_document.iam_for_lambda.json
}
