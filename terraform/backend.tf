terraform {
  backend "s3" {
    bucket         = "eks-cicd-tfstate-467638030796"
    key            = "eks-cicd/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "eks-cicd-tfstate-lock"
    encrypt        = true
  }
}