# Real-time Processing Module - Variables

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "shard_count" {
  description = "Number of Kinesis shards"
  type        = number
  default     = 10
}

variable "kms_key_id" {
  description = "KMS key ID for encryption"
  type        = string
}

variable "s3_bucket_arn" {
  description = "ARN of the S3 bucket for data storage"
  type        = string
}

variable "rds_endpoint" {
  description = "RDS Aurora endpoint"
  type        = string
}

variable "rds_database" {
  description = "RDS Aurora database name"
  type        = string
}

variable "rds_username" {
  description = "RDS Aurora username"
  type        = string
}

variable "redis_endpoint" {
  description = "Redis endpoint"
  type        = string
}

variable "log_retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 30
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

