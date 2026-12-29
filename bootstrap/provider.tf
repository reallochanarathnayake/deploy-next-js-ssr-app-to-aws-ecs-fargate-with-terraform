provider "aws" {
  region = "ap-southeast-2"

  default_tags {
    tags = {
      Name        = "nextjs-movies"
      Environment = "bootstrap"
      ManagedBy   = "terraform"
    }
  }
}
