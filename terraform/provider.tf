terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.5.0"
   backend "s3" {
     bucket         = "ap-south-1-tws-e-commerce-app-terraform-state"
     key            = "terraform.tfstate"
     region         = "ap-south-1"
     use_lockfile     = true
     encrypt        = true
    }
}

provider "aws" {
  region = var.region
}


