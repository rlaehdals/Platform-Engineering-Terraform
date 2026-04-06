terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.28.0"
    }
    awscc = {
      source  = "hashicorp/awscc"
      version = "0.70.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-test-fasdfsd"
    key            = "terraform.tfstate"
    region         = "ap-northeast-2"
    dynamodb_table = "tf_lock"
    encrypt        = true
    profile        = "youth"
  }
}

provider "aws" {
  region  = "ap-northeast-2"
  profile = "youth"
}

provider "awscc" {
  region  = "ap-northeast-2"
  profile = "youth"
}