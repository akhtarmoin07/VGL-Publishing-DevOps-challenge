
# 1. AWS Secrets Manager (Security Best Practice)

resource "aws_secretsmanager_secret" "db_credentials" {
  name        = "${var.project_name}-db-credentials"
  description = "RDS credentials for the ${var.project_name} application."

  # The secret content will be loaded manually after creation, ensuring no hardcoded values.
}


# 2. IAM Roles and Policies


# IAM Policy Document allowing ECS to pull the DB secrets
data "aws_iam_policy_document" "ecs_secret_access" {
  statement {
    effect    = "Allow"
    actions   = ["secretsmanager:GetSecretValue", "secretsmanager:DescribeSecret"]
    resources = [aws_secretsmanager_secret.db_credentials.arn]
  }
}

# IAM Policy for secret access
resource "aws_iam_policy" "ecs_secret_access_policy" {
  name   = "${var.project_name}-ecs-secret-policy"
  policy = data.aws_iam_policy_document.ecs_secret_access.json
}

# ECS Task Execution Role (Required for Fargate to pull ECR images and Secrets)
resource "aws_iam_role" "ecs_task_execution_role" {
  name               = "${var.project_name}-ecs-execution-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action    = "sts:AssumeRole",
      Effect    = "Allow",
      Principal = { Service = "ecs-tasks.amazonaws.com" }
    }]
  })
}

# Attach the standard ECS Task Execution Policy
resource "aws_iam_role_policy_attachment" "ecs_execution_policy" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# Attach the new custom policy for Secrets Manager access
resource "aws_iam_role_policy_attachment" "ecs_execution_role_secrets" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = aws_iam_policy.ecs_secret_access_policy.arn
}

# ECS Task Role (Permissions for the running application)
resource "aws_iam_role" "ecs_task_role" {
  name               = "${var.project_name}-ecs-task-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action    = "sts:AssumeRole",
      Effect    = "Allow",
      Principal = { Service = "ecs-tasks.amazonaws.com" }
    }]
  })
}