variable "state_bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.state_bucket_name))
    error_message = "Must be a valid globally unique S3 bucket name."
  }
}

variable "lock_table_name" {
  type        = string
  description = "DynamoDB table for state locking (e.g. terraform-state-locks-felix)."
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "project_name" {
  type = string
}

variable "team_name" {
  type = string
}
