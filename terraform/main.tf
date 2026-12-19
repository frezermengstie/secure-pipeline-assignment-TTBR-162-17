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

resource "aws_instance" "secure_ec2" {
  ami           = var.ami_id
  instance_type = "t2.micro"

  vpc_security_group_ids = [
    aws_security_group.secure_sg.id
  ]

  tags = {
    Name = "secure-ec2-instance"
  }
}
