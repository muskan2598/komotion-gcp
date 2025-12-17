resource "google_pubsub_topic" "topic" {
  for_each = toset(var.topics)
  project  = var.project_id
  name     = each.value
}
