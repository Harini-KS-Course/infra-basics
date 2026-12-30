resource "google_storage_bucket" "notes" {
  name                        = "${var.project_id}-tf-basics"
  location                    = var.region
  uniform_bucket_level_access = true
  force_destroy               = true

  labels = {
    purpose    = "practice"
    managed-by = "terraform"
  }
}

resource "google_service_account" "reader" {
  account_id   = "tf-basics-reader"
  display_name = "Terraform basics: bucket reader"
}

resource "google_storage_bucket_iam_member" "reader_can_read" {
  bucket = google_storage_bucket.notes.name
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:${google_service_account.reader.email}"
}