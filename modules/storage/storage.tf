resource "google_storage_bucket" "backend-terraform" {
  name          = var.bucket_name
  location      = "US"
  force_destroy = true

  uniform_bucket_level_access = true
}
