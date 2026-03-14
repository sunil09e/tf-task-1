terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}


provider "aws" {
  alias  = "mumbai"
  region = "ap-south-1"
}

provider "aws" {
  alias  = "singapore"
  region = "ap-southeast-1"
}



data "aws_ami" "amazon_linux_mumbai" {
  most_recent = true
  provider    = aws.mumbai
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

data "aws_ami" "amazon_linux_singapore" {
  most_recent = true
  provider    = aws.singapore
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}



resource "aws_instance" "mumbai_instance" {
  ami           = data.aws_ami.amazon_linux_mumbai.id
  provider      = aws.mumbai
  instance_type = "t2.micro"

  tags = {
    Name = "instance_1"
  }
}

resource "aws_instance" "singapore_instance" {
  ami           = data.aws_ami.amazon_linux_singapore.id
  provider      = aws.singapore
  instance_type = "t2.micro"

  tags = {
    Name = "instance_2"
  }
}

