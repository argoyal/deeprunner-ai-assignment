# Financial Platform - Main Terraform Configuration
# Multi-cloud architecture with AWS primary and Azure DR

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.14"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.20"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.10"
    }
  }
}

# Configure AWS Provider
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Owner       = var.owner
    }
  }
}

# Data sources
data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_caller_identity" "current" {}

# Local values
locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Owner       = var.owner
  }

  # VPC CIDR blocks
  vpc_cidr = "10.0.0.0/16"

  # Subnet CIDR blocks
  public_subnets = [
    "10.0.1.0/24", # DMZ Zone
    "10.0.2.0/24"  # DMZ Zone AZ2
  ]

  private_subnets = [
    "10.0.10.0/24", # Web Tier
    "10.0.20.0/24", # Application Tier
    "10.0.30.0/24", # Data Tier
    "10.0.40.0/24", # Processing Tier
    "10.0.50.0/24"  # Management Tier
  ]

  # Database subnets
  database_subnets = [
    "10.0.30.0/24", # Data Tier
    "10.0.31.0/24"  # Data Tier AZ2
  ]
}

# VPC Module
module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  environment  = var.environment
  vpc_cidr     = local.vpc_cidr

  availability_zones = data.aws_availability_zones.available.names

  public_subnets   = local.public_subnets
  private_subnets  = local.private_subnets
  database_subnets = local.database_subnets

  enable_nat_gateway   = true
  enable_vpn_gateway   = false
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = local.common_tags
}

# Security Module
module "security" {
  source = "./modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  vpc_cidr     = local.vpc_cidr
  aws_region   = var.aws_region

  tags = local.common_tags
}

# EKS Cluster Module
module "eks" {
  source = "./modules/eks"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.private_subnet_ids

  cluster_version = var.kubernetes_version
  kms_key_id      = module.security.kms_key_id

  node_groups = {
    fargate = {
      fargate_profile_name = "financial-platform-fargate"
      subnet_ids           = module.vpc.private_subnet_ids
      selectors = [
        {
          namespace = "financial-platform"
          labels = {
            Environment = var.environment
          }
        }
      ]
    }
  }

  tags = local.common_tags
}

# RDS Aurora Module
module "rds" {
  source = "./modules/rds"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.database_subnet_ids

  # Aurora configuration
  engine_version = var.aurora_engine_version
  instances = {
    primary = {
      instance_class = var.aurora_instance_class
    }
    replica = {
      instance_class = var.aurora_instance_class
    }
  }

  # Security
  kms_key_id             = module.security.kms_key_id
  vpc_security_group_ids = [module.security.rds_security_group_id]

  tags = local.common_tags
}

# Storage Module
module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  vpc_cidr     = local.vpc_cidr
  subnet_ids   = module.vpc.private_subnet_ids

  # S3 configuration
  kms_key_id = module.security.kms_key_id

  tags = local.common_tags
}

# Monitoring Module
module "monitoring" {
  source = "./modules/monitoring"

  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region

  # CloudWatch configuration
  kms_key_id         = module.security.kms_key_id
  log_retention_days = var.log_retention_days

  tags = local.common_tags
}

# API Gateway Module
module "api_gateway" {
  source = "./modules/api-gateway"

  project_name = var.project_name
  environment  = var.environment

  # API Gateway configuration
  vpc_id           = module.vpc.vpc_id
  subnet_ids       = module.vpc.private_subnet_ids
  eks_cluster_name = module.eks.cluster_name

  tags = local.common_tags
}

# Real-time Processing Module
module "realtime_processing" {
  source = "./modules/realtime-processing"

  project_name = var.project_name
  environment  = var.environment

  # Kinesis configuration
  shard_count = var.kinesis_shard_count

  # Dependencies
  kms_key_id     = module.security.kms_key_id
  s3_bucket_arn  = module.storage.s3_bucket_arn
  rds_endpoint   = module.rds.cluster_endpoint
  rds_database   = module.rds.cluster_database_name
  rds_username   = module.rds.cluster_master_username
  redis_endpoint = module.storage.redis_primary_endpoint

  tags = local.common_tags
}

