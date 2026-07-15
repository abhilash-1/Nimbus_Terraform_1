terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Create a VPC
resource "aws_vpc" "Nimbus_VPC" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "Public_Nimbus_subnet" {
  vpc_id = aws_vpc.Nimbus_VPC.id
  cidr_block = "10.0.0.1/24"
}