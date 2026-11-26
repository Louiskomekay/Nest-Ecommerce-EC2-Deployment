# EC2 Instance connect endpoint (EICE) for private SSH access to EC2 instances
resource "aws_ec2_instance_connect_endpoint" "instance_connect_endpoint" {
  subnet_id          = aws_subnet.private_app_subnet_az2.id
  security_group_ids = [aws_security_group.eice_security_group.id]

  tags = {
    Name = "${var.project_name}-${var.environment}-eice"
  }
}