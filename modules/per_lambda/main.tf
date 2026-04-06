resource "aws_lambda_function" "lambda" {
  function_name = var.function_name

  image_uri     = var.image_uri
  architectures = ["x86_64"]
  package_type  = "Image"
  memory_size   = var.memory_size

  role    = aws_iam_role.iam_for_lambda.arn
  timeout = 900
  depends_on = [
    aws_iam_role_policy_attachment.lambda_iams,
    aws_cloudwatch_log_group.lambda
  ]

  environment {
    variables = merge(var.variables)
  }

  tracing_config {
    mode = "Active"
  }

  dynamic "vpc_config" {
    for_each = var.vpc_config == null ? [] : [var.vpc_config]
    content {
      security_group_ids = vpc_config.value.security_group_ids
      subnet_ids         = vpc_config.value.subnet_ids
    }
  }

  ephemeral_storage {
    size = var.ephemeral_storage
  }

  dynamic "file_system_config" {
    for_each = var.file_system_config == null ? [] : [var.file_system_config]
    content {
      arn              = file_system_config.value.arn
      local_mount_path = file_system_config.value.local_mount_path
    }
  }
}

resource "aws_cloudwatch_log_group" "lambda" {
  name              = "/aws/lambda/${var.function_name}"
  retention_in_days = var.retention_days
}


resource "aws_iam_role" "iam_for_lambda" {
  name               = var.assume_role_name
  assume_role_policy = var.lambda_trust_policy
}

resource "aws_iam_policy" "lambda_policy" {
  name        = var.policy_name
  description = var.policy_desc

  policy = var.policy_content
}

resource "aws_iam_role_policy_attachment" "lambda_iams" {
  role       = aws_iam_role.iam_for_lambda.name
  policy_arn = aws_iam_policy.lambda_policy.arn
}

