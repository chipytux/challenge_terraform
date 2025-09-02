output "bucket_name" {
  description = "O nome do bucket criado"
  value       = google_storage_bucket.backend-terraform.name
}
