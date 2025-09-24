# Financial Platform - Outputs Configuration

# VPC Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = module.vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = module.vpc.private_subnet_ids
}

output "database_subnet_ids" {
  description = "IDs of the database subnets"
  value       = module.vpc.database_subnet_ids
}

# EKS Outputs
output "eks_cluster_id" {
  description = "ID of the EKS cluster"
  value       = module.eks.cluster_id
}

output "eks_cluster_arn" {
  description = "ARN of the EKS cluster"
  value       = module.eks.cluster_arn
}

output "eks_cluster_endpoint" {
  description = "Endpoint of the EKS cluster"
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_security_group_id" {
  description = "Security group ID of the EKS cluster"
  value       = module.eks.cluster_security_group_id
}

# RDS Outputs
output "rds_cluster_id" {
  description = "ID of the RDS Aurora cluster"
  value       = module.rds.cluster_id
}

output "rds_cluster_arn" {
  description = "ARN of the RDS Aurora cluster"
  value       = module.rds.cluster_arn
}

output "rds_cluster_endpoint" {
  description = "Endpoint of the RDS Aurora cluster"
  value       = module.rds.cluster_endpoint
}

output "rds_cluster_reader_endpoint" {
  description = "Reader endpoint of the RDS Aurora cluster"
  value       = module.rds.cluster_reader_endpoint
}

# Security Outputs
output "kms_key_id" {
  description = "ID of the KMS key"
  value       = module.security.kms_key_id
}

output "kms_key_arn" {
  description = "ARN of the KMS key"
  value       = module.security.kms_key_arn
}

output "waf_web_acl_id" {
  description = "ID of the WAF Web ACL"
  value       = module.security.waf_web_acl_id
}

# Storage Outputs
output "s3_bucket_id" {
  description = "ID of the S3 bucket"
  value       = module.storage.s3_bucket_id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = module.storage.s3_bucket_arn
}

# API Gateway Outputs
output "api_gateway_id" {
  description = "ID of the API Gateway"
  value       = module.api_gateway.api_gateway_id
}

output "api_gateway_arn" {
  description = "ARN of the API Gateway"
  value       = module.api_gateway.api_gateway_arn
}

# Monitoring Outputs
output "cloudwatch_log_group_name" {
  description = "Name of the CloudWatch log group"
  value       = module.monitoring.cloudwatch_log_group_name
}

# Real-time Processing Outputs
output "kinesis_stream_arn" {
  description = "ARN of the Kinesis stream"
  value       = module.realtime_processing.kinesis_stream_arn
}

output "kinesis_stream_name" {
  description = "Name of the Kinesis stream"
  value       = module.realtime_processing.kinesis_stream_name
}

# Cost Estimation
output "estimated_monthly_cost" {
  description = "Estimated monthly cost for the infrastructure"
  value       = "See cost analysis in documentation"
}

# Compliance Status
output "compliance_status" {
  description = "Compliance status for SOC 2 and PCI-DSS"
  value = {
    soc2_compliance    = var.enable_soc2_compliance
    pci_dss_compliance = var.enable_pci_dss_compliance
    data_residency     = var.data_residency_region
  }
}

