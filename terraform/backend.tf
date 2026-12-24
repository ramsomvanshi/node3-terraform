terraform {
  backend "s3" {
    bucket       = "my-terraform-state-2026-omtambe"
    key          = "node3/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}