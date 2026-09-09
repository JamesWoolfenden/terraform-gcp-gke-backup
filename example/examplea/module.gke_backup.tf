# holden:ignore:HLD_TF_026 — examples intentionally use ../../ to reference the local module root
# holden:ignore:HLD_TF_065: for expansion
module "gke_backup" {
  source       = "../../"
  name         = "example-backup-plan"
  location     = "europe-west2"
  cluster      = "projects/${data.google_project.current.project_id}/locations/europe-west2/clusters/${var.cluster_name}"
  kms_key_name = google_kms_crypto_key.gkebackup.id

  depends_on = [google_kms_crypto_key_iam_member.gkebackup_service_agent]
}
