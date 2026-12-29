provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Name        = "nextjs-movies"
      Environment = "dev"
      ManagedBy   = "terraform"
    }
  }
}
