output "trigger_id" {
  value = google_cloudbuild_trigger.build_admin.id
}

output "trigger_name" {
  value = google_cloudbuild_trigger.build_admin.name
}
