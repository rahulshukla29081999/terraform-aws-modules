# key- pair (login)

resource "aws_key_pair" "my_key_pair" {
  key_name   = "${var.env}-infra-app-key-ec2"
  public_key = file("terra-key-ec2.pub")

  tags = {
  Environment = var.env
}
}

# VPC $ Security Grpup

resource "aws_default_vpc" "default" {
}

resource "aws_security_group" "my_security_group" {
  name        = "${var.env}-infra-app-sg"
  description = "It will add a TF generated security grp"
  vpc_id      = aws_default_vpc.default.id #Interpolation  

  #Inbound rule
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH access from anywhere"

  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP access from anywhere"

  }

  #Outbound rule
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # -1 means all protocols
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }

  tags = {
    Name = "${var.env}-infra-app-sg"
    Environment = var.env
  }
}
# EC2 Instance
resource "aws_instance" "my_instance" {
 count = var.instance_count


  depends_on      = [aws_security_group.my_security_group, aws_key_pair.my_key_pair] #Meta Argument
  key_name        = aws_key_pair.my_key_pair.key_name                                #Interpolation
  security_groups = [aws_security_group.my_security_group.name]                      #Interpolation
  #   instance_type   = var.ec2_instance_type
  instance_type = var.instance_type
  ami           = var.ec2_ami_id           #Ubuntu


  root_block_device {
    volume_size = var.env == "prd" ? 20 : 10
    volume_type = "gp3"
  }
  tags = {
    Name = "${var.env}-infra-app-ec2"
    Environment = var.env

  }
} 