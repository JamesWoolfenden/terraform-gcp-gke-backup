variable "name" {
  type        = string
  description = "Name of the GKE backup plan"

  validation {
    condition     = can(regex("^[a-z][-a-z0-9]{0,62}$", var.name))
    error_message = "var.name must be lowercase and start with a letter"
  }
}

variable "location" {
  type        = string
  description = "Region the backups are stored in"
  default     = "europe-west2"

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "var.location must be a non-empty string"
  }
}

variable "cluster" {
  type        = string
  description = "Relative name of the GKE cluster to back up, e.g. projects/PROJECT_ID/locations/LOCATION/clusters/CLUSTER_NAME"

  validation {
    condition     = can(regex("^projects/[^/]+/locations/[^/]+/clusters/[^/]+$", var.cluster))
    error_message = "var.cluster must be of the form projects/<project>/locations/<location>/clusters/<name>"
  }
}

variable "kms_key_name" {
  type        = string
  description = "Resource name of the Cloud KMS key used to encrypt backup data (CMEK)"

  validation {
    condition     = length(trimspace(var.kms_key_name)) > 0
    error_message = "var.kms_key_name must be a non-empty string"
  }
}

variable "description" {
  type        = string
  description = "Description of the backup plan"
  default     = "Managed by Terraform"

  validation {
    condition     = length(trimspace(var.description)) > 0
    error_message = "var.description must be a non-empty string"
  }
}

variable "cron_schedule" {
  type        = string
  description = "Cron expression controlling when backups are taken, in UTC"
  default     = "0 2 * * *"

  validation {
    condition     = length(split(" ", trimspace(var.cron_schedule))) == 5
    error_message = "var.cron_schedule must be a five-field cron expression"
  }
}

variable "backup_retain_days" {
  type        = number
  description = "Days a backup is retained before it is deleted"
  default     = 30

  validation {
    condition     = var.backup_retain_days >= 1 && var.backup_retain_days <= 365
    error_message = "var.backup_retain_days must be between 1 and 365"
  }
}

variable "backup_delete_lock_days" {
  type        = number
  description = "Days a backup cannot be deleted for after creation"
  default     = 7

  validation {
    condition     = var.backup_delete_lock_days >= 0 && var.backup_delete_lock_days <= 90
    error_message = "var.backup_delete_lock_days must be between 0 and 90"
  }
}

variable "retention_policy_locked" {
  type        = bool
  description = "Whether the retention policy is locked, making it immutable"
  default     = false
}

variable "include_volume_data" {
  type        = bool
  description = "Whether PersistentVolume data is included in backups. Volume data is the dominant cost of GKE Backup; set to false for stateless workloads."
  default     = true
}

# holden:ignore:HLD_TF_050 - boolean toggle controlling whether Kubernetes Secret
# objects are in the backup scope. It carries no credential material itself, and
# marking it sensitive would redact the backup scope from plan output.
variable "include_secrets" {
  type        = bool
  description = "Whether Kubernetes Secret resources are included in backups"
  default     = true
}

variable "paused" {
  type        = bool
  description = "Whether the backup schedule is suspended. Pausing stops new backups without destroying the plan or its existing backups."
  default     = false
}

variable "labels" {
  type        = map(string)
  description = "Labels applied to the backup plan, merged with the provider default_labels"
  default     = {}

  validation {
    condition     = alltrue([for k in keys(var.labels) : can(regex("^[a-z][a-z0-9_-]{0,62}$", k))])
    error_message = "var.labels keys must start with a lowercase letter and contain only lowercase letters, digits, underscores and dashes (max 63 chars)"
  }

  validation {
    condition     = alltrue([for v in values(var.labels) : can(regex("^[a-z0-9_-]{0,63}$", v))])
    error_message = "var.labels values must contain only lowercase letters, digits, underscores and dashes (max 63 chars)"
  }
}
