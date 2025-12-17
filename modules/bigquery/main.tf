resource "google_bigquery_dataset" "analytics" {
  project    = var.project_id
  dataset_id = var.dataset_id
  location   = var.location
  labels = { app = "komotion" }
}

# Optional static table example
resource "google_bigquery_table" "videos_metadata" {
  dataset_id = google_bigquery_dataset.analytics.dataset_id
  table_id   = "videos_metadata"
  schema     = <<EOF
[
  {"name":"video_id","type":"STRING","mode":"REQUIRED"},
  {"name":"tenant_id","type":"STRING","mode":"REQUIRED"},
  {"name":"status","type":"STRING"},
  {"name":"category","type":"STRING"},
  {"name":"created_at","type":"TIMESTAMP"},
  {"name":"duration_sec","type":"INT64"},
  {"name":"size_mb","type":"FLOAT64"}
]
EOF
}
