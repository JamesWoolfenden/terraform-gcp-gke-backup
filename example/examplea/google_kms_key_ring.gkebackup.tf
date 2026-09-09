resource "google_kms_key_ring" "gkebackup" {
  name     = "gkebackup-keyring"
  location = "europe-west2"
}
