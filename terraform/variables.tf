# Financial Platform - Variables Configuration

# General Configuration
variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "financial-platform"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "prod"
}

variable "owner" {
  description = "Owner of the resources"
  type        = string
  default     = "financial-team"
}

# AWS Configuration
variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "eu-west-1"
}

# Kubernetes Configuration
variable "kubernetes_version" {
  description = "Kubernetes version for EKS cluster"
  type        = string
  default     = "1.28"
}

# RDS Aurora Configuration
variable "aurora_engine_version" {
  description = "Aurora PostgreSQL engine version"
  type        = string
  default     = "15.4"
}

variable "aurora_instance_class" {
  description = "Aurora instance class"
  type        = string
  default     = "db.r6g.large"
}

# Kinesis Configuration
variable "kinesis_shard_count" {
  description = "Number of Kinesis shards"
  type        = number
  default     = 10
}

# Monitoring Configuration
variable "log_retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 30
}

# Security Configuration
variable "enable_waf" {
  description = "Enable AWS WAF"
  type        = bool
  default     = true
}

variable "enable_shield" {
  description = "Enable AWS Shield Advanced"
  type        = bool
  default     = true
}

variable "enable_guardduty" {
  description = "Enable AWS GuardDuty"
  type        = bool
  default     = true
}

# Compliance Configuration
variable "enable_soc2_compliance" {
  description = "Enable SOC 2 compliance features"
  type        = bool
  default     = true
}

variable "enable_pci_dss_compliance" {
  description = "Enable PCI-DSS compliance features"
  type        = bool
  default     = true
}

# Data Residency
variable "data_residency_region" {
  description = "Primary data residency region for EU users"
  type        = string
  default     = "eu-west-1"
}

# Performance Configuration
variable "target_concurrent_users" {
  description = "Target number of concurrent users"
  type        = number
  default     = 10000
}

variable "target_transactions_per_minute" {
  description = "Target transactions per minute"
  type        = number
  default     = 50000
}

variable "target_latency_ms" {
  description = "Target latency in milliseconds"
  type        = number
  default     = 100
}

