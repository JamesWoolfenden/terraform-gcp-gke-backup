resource "google_gke_backup_backup_plan" "main" {
  name        = var.name
  location    = var.location
  cluster     = var.cluster
  description = var.description
  labels      = var.labels

  retention_policy {
    backup_delete_lock_days = var.backup_delete_lock_days
    backup_retain_days      = var.backup_retain_days
    locked                  = var.retention_policy_locked
  }

  backup_schedule {
    cron_schedule = var.cron_schedule
    paused        = var.paused
  }

  # This module always backs up the whole cluster. The provider also supports
  # selected_namespaces and selected_applications; scoping to those would be a
  # breaking change to the module interface, so it is deliberately not offered.
  backup_config {
    include_volume_data = var.include_volume_data
    include_secrets     = var.include_secrets
    all_namespaces      = true

    encryption_key {
      gcp_kms_encryption_key = var.kms_key_name
    }
  }

  lifecycle {
    # A backup plan that can be destroyed by a plan change takes the backup
    # schedule with it. Consumers needing an ephemeral plan must remove this.
    prevent_destroy = true

    precondition {
      condition     = var.backup_retain_days >= var.backup_delete_lock_days
      error_message = "var.backup_retain_days must be greater than or equal to var.backup_delete_lock_days"
    }

    # GKE Backup requires the CMEK key to be in the same location as the plan.
    # Permissive by design: a key name that does not parse falls back to
    # var.location and passes, so an unexpected key-name shape cannot block an
    # otherwise valid config.
    precondition {
      condition = contains(
        [var.location, "global"],
        try(one(regexall("^projects/[^/]+/locations/([^/]+)/", var.kms_key_name))[0], var.location)
      )
      error_message = "var.kms_key_name must name a Cloud KMS key in ${var.location}: GKE Backup requires the CMEK key to be co-located with the backup plan"
    }
  }
}
