variable "aws_region" {
  type        = string
  description = "AWS region for deployment"
  default     = "us-east-1"
}

variable "app_name" {
  type        = string
  description = "Application name"
  default     = "rdicidr"
}

variable "container_image" {
  type        = string
  description = "Full image URI to deploy, pinned to an immutable tag (e.g. <acct>.dkr.ecr.<region>.amazonaws.com/rdicidr:<git-sha>)"

  validation {
    condition     = !can(regex("^123456789012\\.", var.container_image)) && !endswith(var.container_image, ":latest")
    error_message = "container_image must be a real image URI pinned to an immutable tag, not the placeholder account or :latest."
  }
}

variable "container_port" {
  type        = number
  description = "Port the container listens on"
  default     = 80
}

variable "health_check_path" {
  type        = string
  description = "Health check endpoint path"
  default     = "/health"
}

variable "desired_count" {
  type        = number
  description = "Number of ECS tasks to run"
  default     = 1
}

variable "environment" {
  type        = string
  description = "Deployment environment; scopes resource names, tags and state"

  validation {
    condition     = contains(["devel", "stage"], var.environment)
    error_message = "environment must be one of: devel, stage."
  }
}
