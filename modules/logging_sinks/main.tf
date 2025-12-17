resource "google_logging_project_sink" "sink" {
  name                   = "komotion-to-observability"
  project                = var.source_project_id
  destination            = "logging.googleapis.com/projects/${var.dest_project_id}/locations/global/buckets/${var.dest_bucket}"
  filter                 = "resource.type = \"cloud_run_revision\""
  unique_writer_identity = true
}

# Bind writer in destination project (requires running in dest project context)
# Note: Apply this from Observability env referencing writer_identity via remote state or manual
