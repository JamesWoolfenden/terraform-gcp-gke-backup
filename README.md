# terraform-gcp-gke-backup

[![Build Status](https://github.com/JamesWoolfenden/terraform-gcp-gke-backup/workflows/Verify/badge.svg?branch=master)](https://github.com/JamesWoolfenden/terraform-gcp-gke-backup)
[![Latest Release](https://img.shields.io/github/release/terraform-gcp-gke-backup.svg)](https://github.com/JamesWoolfenden/terraform-gcp-gke-backup/releases/latest)
[![GitHub tag (latest SemVer)](https://img.shields.io/github/tag/JamesWoolfenden/terraform-gcp-gke-backup.svg?label=latest)](https://github.com/JamesWoolfenden/terraform-gcp-gke-backup/releases/latest)
![Terraform Version](https://img.shields.io/badge/tf-%3E%3D1.5.0-blue.svg)
[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)

Terraform module for a Backup for GKE backup plan that encrypts backup data
with a customer-managed key. Exercises holden's
`google_gke_backup_backup_plan` policies.

## Usage

Add **module.gke_backup.tf** to your code:-

```terraform
module "gke_backup" {
  source       = "jameswoolfenden/gke-backup/gcp"
  version      = "0.0.1"
  name         = "example-backup-plan"
  location     = "europe-west2"
  cluster      = "projects/${data.google_project.current.project_id}/locations/europe-west2/clusters/example-cluster"
  kms_key_name = google_kms_crypto_key.gkebackup.id
}
```

The target cluster must have the Backup for GKE agent enabled
(`addons_config.gke_backup_agent_config.enabled = true`) before a plan can be
created. `backup_delete_lock_days` sets a window during which backups cannot
be deleted; setting `retention_policy_locked = true` makes the whole retention
policy immutable, so leave it false until the values are settled.

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [google_gke_backup_backup_plan.main](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/gke_backup_backup_plan) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_backup_delete_lock_days"></a> [backup\_delete\_lock\_days](#input\_backup\_delete\_lock\_days) | Days a backup cannot be deleted for after creation | `number` | `7` | no |
| <a name="input_backup_retain_days"></a> [backup\_retain\_days](#input\_backup\_retain\_days) | Days a backup is retained before it is deleted | `number` | `30` | no |
| <a name="input_cluster"></a> [cluster](#input\_cluster) | Relative name of the GKE cluster to back up, e.g. projects/PROJECT\_ID/locations/LOCATION/clusters/CLUSTER\_NAME | `string` | n/a | yes |
| <a name="input_cron_schedule"></a> [cron\_schedule](#input\_cron\_schedule) | Cron expression controlling when backups are taken, in UTC | `string` | `"0 2 * * *"` | no |
| <a name="input_description"></a> [description](#input\_description) | Description of the backup plan | `string` | `"Managed by Terraform"` | no |
| <a name="input_include_secrets"></a> [include\_secrets](#input\_include\_secrets) | Whether Kubernetes Secret resources are included in backups | `bool` | `true` | no |
| <a name="input_include_volume_data"></a> [include\_volume\_data](#input\_include\_volume\_data) | Whether PersistentVolume data is included in backups. Volume data is the dominant cost of GKE Backup; set to false for stateless workloads. | `bool` | `true` | no |
| <a name="input_kms_key_name"></a> [kms\_key\_name](#input\_kms\_key\_name) | Resource name of the Cloud KMS key used to encrypt backup data (CMEK) | `string` | n/a | yes |
| <a name="input_labels"></a> [labels](#input\_labels) | Labels applied to the backup plan, merged with the provider default\_labels | `map(string)` | `{}` | no |
| <a name="input_location"></a> [location](#input\_location) | Region the backups are stored in | `string` | `"europe-west2"` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the GKE backup plan | `string` | n/a | yes |
| <a name="input_paused"></a> [paused](#input\_paused) | Whether the backup schedule is suspended. Pausing stops new backups without destroying the plan or its existing backups. | `bool` | `false` | no |
| <a name="input_retention_policy_locked"></a> [retention\_policy\_locked](#input\_retention\_policy\_locked) | Whether the retention policy is locked, making it immutable | `bool` | `false` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID of the GKE backup plan |
| <a name="output_uid"></a> [uid](#output\_uid) | System-generated UID of the GKE backup plan |
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->

## Help

**Got a question?**

File a GitHub [issue](https://github.com/JamesWoolfenden/terraform-gcp-gke-backup/issues).

## Copyrights

Copyright © 2019-2026 [Jim Woolfenden](https://github.com/JamesWoolfenden)

## License

See [LICENSE](LICENSE) for full details.


<!-- BEGINNING OF PRE-COMMIT-PIKE DOCS HOOK -->
The Terraform resource required is:

```golang
# apply role
resource "google_project_iam_custom_role" "terraform_pike" {
  project     = "pike-477416"
  role_id     = "terraform_pike"
  title       = "terraform_pike"
  description = "A user with least privileges"
  permissions = [
    "gkebackup.backupPlans.create",
    "gkebackup.backupPlans.delete",
    "gkebackup.backupPlans.get",
    "gkebackup.backupPlans.update"
  ]
}

# plan role
resource "google_project_iam_custom_role" "terraform_pike_plan" {
  project     = "pike-477416"
  role_id     = "terraform_pike_plan"
  title       = "terraform_pike_plan"
  description = "A user with least privileges"
  permissions = [
    "gkebackup.backupPlans.get"
  ]
}


```
<!-- END OF PRE-COMMIT-PIKE DOCS HOOK -->
