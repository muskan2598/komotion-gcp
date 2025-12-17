# Placeholder: configure your GitHub connection/CSR separately
resource "google_cloudbuild_trigger" "build_admin" {
  name        = var.trigger_name
  description = "Build & push admin image"
  filename    = "ci/cloudbuild.yaml"
  github {
    owner = "your-org"
    name  = var.repo_source
    push {
      branch = "main"
    }
  }
}
