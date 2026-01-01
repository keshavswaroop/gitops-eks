resource "aws_security_group" "bastion" {
  name   = "eks-bastion-sg"
  vpc_id = module.vpc.vpc_id

  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["49.37.169.114/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "bastion" {
  ami           = "ami-02b8269d5e85954ef" # Ubuntu (ap-south-1)
  instance_type = "t3.micro"

  subnet_id              = module.vpc.public_subnets[0]
  vpc_security_group_ids = [aws_security_group.bastion.id]

  key_name = "cicd"

  associate_public_ip_address = true

  iam_instance_profile = aws_iam_instance_profile.bastion_profile.name


  tags = {
    Name = "eks-bastion"
  }
}
