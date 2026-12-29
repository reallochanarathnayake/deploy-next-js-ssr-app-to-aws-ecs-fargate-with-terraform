terraform {
  backend "s3" {
    bucket       = "nextjs-movies-tfstate"
    key          = "bootstrap/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
