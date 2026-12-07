terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-west-1"

  default_tags {
    tags = {
      Service     = var.service_name
      Team        = var.team
      Environment = var.environment
      ManagedBy   = "golden-path/service-baseline"
    }
  }
}
