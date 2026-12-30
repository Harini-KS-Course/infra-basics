output "bucket_url" {
  value = google_storage_bucket.notes.url
}

output "reader_email" {
  value = google_service_account.reader.email
}