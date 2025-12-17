provider "google" { 
  project      = var.observability_project_id
  access_token = "dummy_token_for_plan_only"
}

resource "google_logging_project_bucket_config" "central_logs" {
  project  = var.observability_project_id
  location = "global"
  bucket_id = var.log_bucket_id
  retention_days = 30
}
