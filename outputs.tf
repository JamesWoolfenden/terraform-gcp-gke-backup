output "id" {
  value       = google_gke_backup_backup_plan.main.id
  description = "ID of the GKE backup plan"
}

output "uid" {
  value       = google_gke_backup_backup_plan.main.uid
  description = "System-generated UID of the GKE backup plan"
}
