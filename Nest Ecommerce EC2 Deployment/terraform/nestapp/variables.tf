#Environment variables
variable "aws_region" {
  description = "The AWS region for the project"
  type        = string
}

variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "environment" {
  description = "The environment for the project (dev, staging, prod)"
  type        = string
}

variable "project_directory" {
  description = "The directory for the project"
  type        = string
}

#VPC
variable "anywhere_cidr" {
  description = "The CIDR block for anywhere on the internet"
  type        = string
}
variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}
variable "public_subnet_az1_cidr" {
  description = "The CIDR block for the public subnet in Availability Zone 1"
  type        = string
}
variable "public_subnet_az2_cidr" {
  description = "The CIDR block for the public subnet in Availability Zone 2"
  type        = string
}
variable "private_app_subnet_az1_cidr" {
  description = "The CIDR block for the private app subnet in Availability Zone 1"
  type        = string
}
variable "private_app_subnet_az2_cidr" {
  description = "The CIDR block for the private app subnet in Availability Zone 2"
  type        = string
}
variable "private_data_subnet_az1_cidr" {
  description = "The CIDR block for the private database subnet in Availability Zone 1"
  type        = string
}
variable "private_data_subnet_az2_cidr" {
  description = "The CIDR block for the private database subnet in Availability Zone 2"
  type        = string
}

#Secrets Manager
variable "secret_name" {
  description = "Secret name"
  type        = string
}

# RDS 
variable "multi_az_deployment" {
  description = "Enable Multi-AZ deployment"
  type        = bool
}

variable "database_instance_identifier" {
  description = "RDS instance identifier"
  type        = string
}

variable "database_instance_class" {
  description = "RDS instance class (e.g., db.t3.micro)"
  type        = string
}

variable "database_engine" {
  description = "Database engine (mysql, postgres, mariadb)"
  type        = string
}

variable "database_engine_version" {
  description = "Database engine version (e.g., 8.0.39)"
  type        = string
}

variable "publicly_accessible" {
  description = "Make RDS publicly accessible"
  type        = bool
}

#EC2
variable "amazon_linux_ami_id" {
  description = "The AMI ID for Amazon Linux 2"
  type        = string
}

variable "ec2_instance_type" {
  description = "The EC2 instance type"
  type        = string
}

variable "flyway_version" {
  description = "Flyway CLI Version"
  type        = string
}

variable "sql_script_s3_uri" {
  description = "S3 URI for SQL migration script"
  type        = string
}

# ACM 
variable "domain_name" {
  description = "Primary domain name"
  type        = string
}

variable "alternative_names" {
  description = "Alternative domain names (SANs)"
  type        = string
}

# ALB 
variable "target_type" {
  description = "Target type (ip, instance, lambda)"
  type        = string
}

variable "health_check_path" {
  description = "Health check path"
  type        = string
  default     = "/"
}

# SNS 
variable "operator_email" {
  description = "Email for SNS notifications"
  type        = string
}

# Route 53
variable "record_name" {
  description = "Route 53 record name"
  type        = string
}

# ASG
variable "web_files_s3_uri" {
  description = "S3 URI for application code"
  type        = string
}

variable "service_provider_file_s3_uri" {
  description = "S3 URI for service provider file"
  type        = string
}

variable "application_code_file_name" {
  description = "Application code file name"
  type        = string
}
