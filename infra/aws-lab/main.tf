terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "random_id" "suffix" {
  byte_length = 3
}

resource "aws_s3_bucket" "crm_storage" {
  bucket = "crm-vortex-aws-lab-${random_id.suffix.hex}"
}

resource "aws_ssm_parameter" "jwt_secret" {
  name  = "/crm-vortex/aws-lab/app-jwt-secret"
  type  = "String"
  value = "segredo-de-teste-educacional-crm-vortex"
}

resource "aws_sqs_queue" "crm_events_queue" {
  name                      = "crm-vortex-events-aws-lab"
  message_retention_seconds = 86400
}

output "s3_bucket_name" {
  value = aws_s3_bucket.crm_storage.bucket
}

output "ssm_jwt_secret_name" {
  value = aws_ssm_parameter.jwt_secret.name
}

output "sqs_queue_url" {
  value = aws_sqs_queue.crm_events_queue.id
}