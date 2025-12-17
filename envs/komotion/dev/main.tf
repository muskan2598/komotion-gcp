module "artifact_registry" {
  source         = "../../../modules/artifact_registry"
  project_id     = var.komotion_project_id
  region         = var.region
  repository_id  = var.artifact_repo_id
}

module "cloud_run" {
  source          = "../../../modules/cloud_run"
  project_id      = var.komotion_project_id
  region          = var.region
  service_name    = var.cloud_run_service_name
  image           = "${var.region}-docker.pkg.dev/${var.komotion_project_id}/${var.artifact_repo_id}/komotion-admin:latest"
  service_account = var.runtime_sa_email
  env_vars = {
    KOMOTION_PROJECT = var.komotion_project_id
  }
}

module "firestore" {
  source      = "../../../modules/firestore"
  project_id  = var.komotion_project_id
  region      = var.region
}

module "iam" {
  source             = "../../../modules/iam"
  project_id         = var.komotion_project_id
  runtime_sa_email   = var.runtime_sa_email
  migration_sa_email = var.migration_sa_email
}

module "media_cdn" {
  source       = "../../../modules/media_cdn"
  project_id   = var.komotion_project_id
  origin_name  = var.cdn_origin_name
  gcs_bucket   = var.videos_bucket_url
  service_name = var.cdn_service_name
  hostname     = var.cdn_hostname
}

module "pubsub" {
  source     = "../../../modules/pubsub"
  project_id = var.komotion_project_id
  topics     = ["video-uploaded", "transcode-completed"]
}

module "transcoder" {
  source     = "../../../modules/transcoder"
  project_id = var.komotion_project_id
  location   = var.region
  templates  = ["h264-720p"]
}
