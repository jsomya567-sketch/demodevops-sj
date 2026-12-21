terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

  }
}


provider "aws" {
  region = "eu-north-1"
}

 resource "aws_secretsmanager_secret" "mysecret" {
  name = "demo-secret"
  type = "my first secret"
 

  tags = {
    project       = "Terraform"
    Environment = "Dev"
  }
 }