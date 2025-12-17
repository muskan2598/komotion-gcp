variable "komotion_project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "asia-south1"
}

variable "artifact_repo_id" {
  type    = string
  default = "komotion-images"
}

variable "cloud_run_service_name" {
  type    = string
  default = "komotion-admin"
}

variable "runtime_sa_email" {
  type = string
}

variable "migration_sa_email" {
  type    = string
  default = null
}

variable "cdn_origin_name" {
  type = string
}

variable "videos_bucket_url" {
  type = string # gs://bucket-name
}

variable "cdn_service_name" {
  type = string
}

variable "cdn_hostname" {
  type = string
}
