resource "google_kms_crypto_key" "gkebackup" {
  name                       = "gkebackup-key"
  key_ring                   = google_kms_key_ring.gkebackup.id
  rotation_period            = "2592000s"
  destroy_scheduled_duration = "604800s"

  lifecycle {
    prevent_destroy = true
  }
}
