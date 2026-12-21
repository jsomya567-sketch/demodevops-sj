terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }

    local = {
      source  = "hashicorp/local"
      version = "~>2.5"
    }
  }


  backend "s3" {
    bucket       = "sj1-s3-bucket"
    key          = "terraform-dev.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }

}


provider "aws" {
  # Configuration options
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key
  region     = var.aws_region
}

resource "aws_s3_bucket" "sj1_s3_bucket" {
  bucket = "sj1-s3-bucket"


  tags = {
    Name        = "sj1-s3-bucket"
    Environment = "Dev"
  }
}