terraform {
  backend "s3" {
    bucket       = "my-terraform-state-bucket-2-tier-architecture"
    key          = "2-tier-architecture/terraform.tfstate"
    region       = "ap-south-2"
    use_lockfile = true
    encrypt      = true
  }
} 