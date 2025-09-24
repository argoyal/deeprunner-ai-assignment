# RDS Aurora Module - Outputs

output "cluster_id" {
  description = "ID of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.id
}

output "cluster_arn" {
  description = "ARN of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.arn
}

output "cluster_identifier" {
  description = "Identifier of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.cluster_identifier
}

output "cluster_endpoint" {
  description = "Writer endpoint of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.endpoint
}

output "cluster_reader_endpoint" {
  description = "Reader endpoint of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.reader_endpoint
}

output "cluster_port" {
  description = "Port of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.port
}

output "cluster_database_name" {
  description = "Name of the database"
  value       = aws_rds_cluster.main.database_name
}

output "cluster_master_username" {
  description = "Master username of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.master_username
}

output "cluster_master_password" {
  description = "Master password of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.master_password
  sensitive   = true
}

output "cluster_hosted_zone_id" {
  description = "Hosted zone ID of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.hosted_zone_id
}

output "cluster_backup_retention_period" {
  description = "Backup retention period of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.backup_retention_period
}

output "cluster_preferred_backup_window" {
  description = "Preferred backup window of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.preferred_backup_window
}

output "cluster_preferred_maintenance_window" {
  description = "Preferred maintenance window of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.preferred_maintenance_window
}

output "cluster_engine" {
  description = "Engine of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.engine
}

output "cluster_engine_version" {
  description = "Engine version of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.engine_version
}

output "cluster_storage_encrypted" {
  description = "Storage encryption status of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.storage_encrypted
}

output "cluster_kms_key_id" {
  description = "KMS key ID of the RDS Aurora cluster"
  value       = aws_rds_cluster.main.kms_key_id
}

output "cluster_instances" {
  description = "Map of RDS Aurora instances"
  value = {
    for k, v in aws_rds_cluster_instance.main : k => {
      id                = v.id
      arn               = v.arn
      identifier        = v.identifier
      instance_class    = v.instance_class
      endpoint          = v.endpoint
      port              = v.port
      availability_zone = v.availability_zone
    }
  }
}

output "db_subnet_group_name" {
  description = "Name of the DB subnet group"
  value       = aws_db_subnet_group.main.name
}

output "db_subnet_group_arn" {
  description = "ARN of the DB subnet group"
  value       = aws_db_subnet_group.main.arn
}

output "secrets_manager_secret_arn" {
  description = "ARN of the Secrets Manager secret"
  value       = aws_secretsmanager_secret.rds_credentials.arn
}

output "secrets_manager_secret_name" {
  description = "Name of the Secrets Manager secret"
  value       = aws_secretsmanager_secret.rds_credentials.name
}

output "cloudwatch_log_group_name" {
  description = "Name of the CloudWatch log group"
  value       = aws_cloudwatch_log_group.rds.name
}

output "cluster_parameter_group_name" {
  description = "Name of the cluster parameter group"
  value       = aws_rds_cluster_parameter_group.main.name
}

output "db_parameter_group_name" {
  description = "Name of the DB parameter group"
  value       = aws_db_parameter_group.main.name
}
