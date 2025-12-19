terraform{
    required_providers {
      aws={
        source = "hashicorp/aws"
        version = "6.26.0"
      }
    }
    backend "s3" {
    bucket = "terrafrom-99"
    key    = "expense-backend-infra" # you should have unique keys with in the bucket, same key should not be used in other repos or tf projects
    region = "us-east-1"
    dynamodb_table = "umashankar"
  } 
    #aws s3 ls s3://terrafrom-99    aws s3api head-bucket --bucket terraform-99    aws s3 ls | findstr terraform   aws sts get-caller-identity  
}
provider "aws" {
    region = "us-east-1"
  
}

