variable "cluster_name" {
  description = "Name of the MerchFlow ECS cluster."
  type        = string
}

variable "service_name" {
  description = "Name of the MerchFlow ECS service."
  type        = string
}

variable "allowed_cidr" {
  description = "Administrator IPv4 CIDR allowed to access the application."
  type        = string
}

variable "family" {
  description = "Name of the MerchFlow ECS task definition family."
  type        = string
}

variable "container_image" {
  description = "ECR image URI, including its tag, for the MerchFlow application."
  type        = string
}

variable "execution_role_arn" {
  description = "ARN of the IAM role ECS uses to pull the image and initialize the task."
  type        = string
}

variable "cpu" {
  description = "Task CPU units. Fargate requires 256 CPU units or more."
  type        = number
  default     = 256
}

variable "memory" {
  description = "Task memory in MiB. 512 MiB is valid for a 256-CPU Fargate task."
  type        = number
  default     = 512
}

variable "tags" {
  description = "Tags applied to the ECS task definition."
  type        = map(string)
  default     = {}
}