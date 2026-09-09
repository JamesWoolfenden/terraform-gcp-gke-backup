variable "cluster_name" {
  type        = string
  description = "Name of the existing GKE cluster to back up"
  default     = "example-cluster"

  validation {
    condition     = length(trimspace(var.cluster_name)) > 0
    error_message = "var.cluster_name must be a non-empty string"
  }
}
