variable "aws_region" {
  description = "AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "cloud-file-storage"
}

variable "vpc_id" {
  description = "Existing VPC ID. If empty, a new VPC will be created."
  type        = string
  default     = ""
}

variable "db_username" {
  description = "Postgres username"
  type        = string
  default     = "dbuser"
}

variable "db_password" {
  description = "Postgres password (sensitive)"
  type        = string
  sensitive   = true
}

variable "allowed_cidr" {
  description = "Allowed CIDR for DB access (limit in production)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "lambda_timeout" {
  description = "Lambda timeout in seconds"
  type        = number
  default     = 30
}
