# Environment
aws_region        = "us-east-1"
project_name      = "nest-app"
environment       = "dev"
project_directory = "nestapp"

# VPC
vpc_cidr                     = "10.0.0.0/16"
public_subnet_az1_cidr       = "10.0.0.0/24"
public_subnet_az2_cidr       = "10.0.1.0/24"
private_app_subnet_az1_cidr  = "10.0.2.0/24"
private_app_subnet_az2_cidr  = "10.0.3.0/24"
private_data_subnet_az1_cidr = "10.0.4.0/24"
private_data_subnet_az2_cidr = "10.0.5.0/24"
anywhere_cidr                = "0.0.0.0/0"

# Secrets Manager
secret_name = "dev-secret"

# RDS
multi_az_deployment          = false
database_instance_identifier = "dev-database"
database_instance_class      = "db.t3.micro"
database_engine              = "mysql"
database_engine_version      = "8.4.11"
publicly_accessible          = false

# EC2
amazon_linux_ami_id = "ami-096ef200a877f36af"
ec2_instance_type   = "t3.micro"
flyway_version      = "13.12.2"
sql_script_s3_uri   = "s3://xproject-dev-app-webfiles/nest/V1__nest.sql"

#ACM
domain_name       = "louiskomekay.click"
alternative_names = "*.louiskomekay.click"

#ALB
target_type       = "instance"
health_check_path = "/index.php"

# SNS
operator_email = "okwoho.kome@gmail.com"

# Route 53
record_name = "www"

# ASG
web_files_s3_uri             = "s3://xproject-dev-app-webfiles/nest/nest.zip"
service_provider_file_s3_uri = "s3://xproject-dev-app-webfiles/nest/AppServiceProvider.php"
application_code_file_name   = "nest"