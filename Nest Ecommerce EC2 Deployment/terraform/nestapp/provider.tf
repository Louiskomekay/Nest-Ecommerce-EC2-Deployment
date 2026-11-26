provider "aws" {
  region  = var.aws_region
  profile = "cloud-projects" #This is the AWS IAM user profile configured on your PC

  default_tags {
    tags = {
      "Automation"  = "Terraform"
      "Project"     = var.project_name
      "Environment" = var.environment
    }
  }
}