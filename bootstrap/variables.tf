variable "state_bucket_name" {
  description = "Globally unique S3 name for the Terraform state"
  type        = string

  validation {
    condition = (
      length(var.state_bucket_name) >= 3 &&
      length(var.state_bucket_name) <= 63
    )
    error_message = "The Bucket name should be 3-63 characters"
  }
}
