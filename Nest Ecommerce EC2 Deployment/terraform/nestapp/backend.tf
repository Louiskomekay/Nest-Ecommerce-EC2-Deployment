# S3 backend with DynamoDB for state locking and consistency
terraform {
  backend "s3" {
    bucket         = "nest-project-terraform-remote-state" #This is the S3 bucket that will store the Terraform state file. You need to create this bucket in your AWS account before running Terraform.
    key            = "nestapp/ec2/terraform.tfstate"       #This is the path within the S3 bucket where the Terraform state file will be stored. You can change this path as per your project structure.
    region         = "us-east-1"                           #This is the AWS region where the S3 bucket is located. You can change this to your preferred region.
    dynamodb_table = "terraform-state-lock"                #This is the DynamoDB table that will be used for state locking and consistency.
    encrypt        = true
    profile        = "cloud-projects" #This is the AWS IAM user profile configured on your PC
  }
}