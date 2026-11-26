# IAM Role for EC2 with S3 access
resource "aws_iam_role" "s3_full_access_role" {
  name = "${var.project_name}-${var.environment}-s3-full-access-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# Attach the S3 Full Access policy to the IAM role
resource "aws_iam_role_policy_attachment" "s3_full_access_attachment" {
  role       = aws_iam_role.s3_full_access_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}

# Instance profile needed for EC2 instances to assume the s3_full_access_role IAM role
resource "aws_iam_instance_profile" "s3_full_access_instance_profile" {
  name = "${var.project_name}-${var.environment}-ec2-instance-profile"
  role = aws_iam_role.s3_full_access_role.name
}