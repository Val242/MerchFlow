output "cluster_arn" {
  description = "ARN of the MerchFlow ECS cluster."
  value       = aws_ecs_cluster.app.arn
}

output "cluster_name" {
  description = "Name of the MerchFlow ECS cluster."
  value       = aws_ecs_cluster.app.name
}

output "service_arn" {
  description = "ARN of the MerchFlow ECS service."
  value       = aws_ecs_service.app.id
}

output "service_name" {
  description = "Name of the MerchFlow ECS service."
  value       = aws_ecs_service.app.name
}

output "task_definition_arn" {
  description = "ARN of the registered MerchFlow ECS task definition."
  value       = aws_ecs_task_definition.app.arn
}

output "task_definition_family" {
  description = "Family name of the registered MerchFlow ECS task definition."
  value       = aws_ecs_task_definition.app.family
}