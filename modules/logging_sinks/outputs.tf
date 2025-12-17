output "sink_name" {
  value = google_logging_project_sink.sink.name
}

output "writer_identity" {
  value = google_logging_project_sink.sink.writer_identity
}
