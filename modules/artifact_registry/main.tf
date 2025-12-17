resource "google_artifact_registry_repository" "repo" {
  location      = var.region
  repository_id = var.repository_id
  format        = "DOCKER"
  description   = "Komotion container images"
}

output "repo_uri" { value = google_artifact_registry_repository.repo.id }
