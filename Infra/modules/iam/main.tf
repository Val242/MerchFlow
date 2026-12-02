resource "aws_iam_user" "jenkins-user" {
  name = var.iam_user_name
  path = var.iam_user_path

  tags = var.iam_user_tags
}

data "aws_iam_policy_document" "jenkins_permissions" {
  statement {
    effect = "Allow"
    actions = [
      "s3:ListAllMyBuckets",
      "ec2:Describe*",
      "ecr:*",
      "ecs:*"
    ]
    resources = ["*"]
  }
}

resource "aws_iam_user_policy" "jenkins_permissions" {
  name   = var.iam_policy_name
  user   = aws_iam_user.jenkins-user.name
  policy = data.aws_iam_policy_document.jenkins_permissions.json
}

resource "aws_iam_access_key" "jenkins_user_key" {
  user = aws_iam_user.jenkins-user.name
}

# 1. IAM Role for ECS Task Execution (allows ECS to pull images & write logs)
resource "aws_iam_role" "ecs_task_execution_role" {
  name = "my-ecs-task-execution-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}