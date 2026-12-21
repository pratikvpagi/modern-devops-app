terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_instance" "app_server" {
  ami           = "ami-07300d93018670078"
  instance_type = "t3.micro"
  subnet_id     = "subnet-0e44c8de29750a069"
  key_name      = "iwayqkey"

  tags = {
    Name = "experimental"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_fastapi" {
  security_group_id = "sg-04b113e16c808788e"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 8000
  ip_protocol       = "tcp"
  to_port           = 8000
  description       = "Allow FastAPI traffic from anywhere"
}
