variable "service_name" {
  description = "Name of the service. Used in every resource name."
  type        = string
}

variable "team" {
  description = "Team that owns the service."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "force_destroy" {
  description = "Allow the bucket to be deleted even if it contains objects."
  type        = bool
  default     = false
}

variable "image_retention_count" {
  description = "Number of images to keep in the ECR repository."
  type        = number
  default     = 50
}
