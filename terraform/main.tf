resource "aws_security_group" "secure_sg" {
  name        = "secure-security-group"
  description = "Security group allowing SSH access from a trusted IP"

  ingress {
    description = "Allow SSH from trusted IP only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.10/32"]
  }

  egress {
    description = "Allow HTTPS outbound traffic"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


# IAM role for EC2
resource "aws_iam_role" "ec2_role" {
  name = "secure-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

# IAM instance profile
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "secure-ec2-profile"
  role = aws_iam_role.ec2_role.name
}



resource "aws_instance" "secure_ec2" {
  ami           = var.ami_id
  instance_type = "t3.micro"

  # Attach security group
  vpc_security_group_ids = [
    aws_security_group.secure_sg.id
  ]

  # Attach IAM instance profile
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  # Enable detailed monitoring
  monitoring = true

  # Enable EBS optimization
  ebs_optimized = true

  # Require IMDSv2
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  # Enable EBS encryption
  root_block_device {
    encrypted   = true
    volume_type = "gp3"
  }

  tags = {
    Name = "secure-ec2-instance"
  }
}

