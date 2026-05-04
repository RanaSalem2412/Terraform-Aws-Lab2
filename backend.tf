terraform {
  backend "s3" {
    bucket = "rana-terraform-state-2026"
    key    = "global/terraform.tfstate"
    region = "us-east-1"
  }
}

