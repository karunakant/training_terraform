terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "4.46.0"
    }
  }
  
}

provider "aws" {
  access_key = "AKIARGKJBRD3G27R7T73"
  secret_key = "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"
  region     = "us-east-1"
}

provider "random" {
  #configuration items
}