# Security group for EC2 intance connect endpoint (EICE)
resource "aws_security_group" "eice_security_group" {
  name        = "${var.project_name}-${var.environment}-eice-sg"
  description = "Allow outbound SSH to VPC cidr"
  vpc_id      = aws_vpc.vpc.id

  egress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-eice-sg"
  }
}

# Security group for application load balancer (ALB)
resource "aws_security_group" "alb_security_group" {
  name        = "${var.project_name}-${var.environment}-alb-sg"
  description = "Allow HTTP/HTTPS from internet"
  vpc_id      = aws_vpc.vpc.id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.anywhere_cidr]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.anywhere_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = -1
    cidr_blocks = [var.anywhere_cidr]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-alb-sg"
  }
}

# Security group for ec2 instances (ECS, EC2)
resource "aws_security_group" "webapp_security_group" {
  name        = "${var.project_name}-${var.environment}-web-sg"
  description = "Allow HTTP/HTTPS from ALB and SSH from EICE"
  vpc_id      = aws_vpc.vpc.id

  ingress {
    description     = "SSH from EICE"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.eice_security_group.id]
  }

  ingress {
    description     = "HTTP"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_security_group.id]
  }

  ingress {
    description     = "HTTPS"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_security_group.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = -1
    cidr_blocks = [var.anywhere_cidr]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-web-sg"
  }
}

# Security group for Data Migrate Server (DMS)
resource "aws_security_group" "dms_security_group" {
  name        = "${var.project_name}-${var.environment}-dms-sg"
  description = "Allow outbound connections from DMS"
  vpc_id      = aws_vpc.vpc.id

  ingress {
    description     = "SSH from EICE"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.eice_security_group.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = -1
    cidr_blocks = [var.anywhere_cidr]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-dms-sg"
  }
}

# Security group for Database Server
resource "aws_security_group" "database_security_group" {
  name        = "${var.project_name}-${var.environment}-db-sg"
  description = "Allow inbound connections to Database Server"
  vpc_id      = aws_vpc.vpc.id

  ingress {
    description     = "Allow traffic from DMS"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.dms_security_group.id]
  }

  ingress {
    description     = "Allow traffic from Web Application Servers"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.webapp_security_group.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = -1
    cidr_blocks = [var.anywhere_cidr]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-db-sg"
  }
}