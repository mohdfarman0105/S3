terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.57.1"
    }
    random ={
        source = "hashicorp/random"
        version = "3.9.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}
resource "random_id" "rand_id" {
 byte_length = 8 
}

resource "aws_s3_bucket" "demo_farman_log" {
  bucket = "demo-farman-log-${random_id.rand_id.hex}"
}

resource "aws_s3_object" "new_data" {
  bucket = aws_s3_bucket.demo_farman_log.id
  key    = "myfile.txt"
  source = "./myfile.txt"
}

output "name" {
    value = random_id.rand_id.hex
  
}