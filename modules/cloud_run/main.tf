resource "google_cloud_run_v2_service" "admin" {
  name     = var.service_name
  location = var.region
  template {
    scaling {
      min_instance_count = var.min_instances
      max_instance_count = var.max_instances
    }
    containers {
      image = var.image
      resources {
        limits = {
          cpu    = "1"
          memory = "512Mi"
        }
      }
      dynamic "env" {
        for_each = var.env_vars
        content {
          name  = env.key
          value = env.value
        }
      }
    }
    service_account = var.service_account
  }
  ingress = "INGRESS_TRAFFIC_ALL"
}

output "cloud_run_service_id" { value = google_cloud_run_v2_service.admin.id }
output "cloud_run_uri" { value = google_cloud_run_v2_service.admin.uri }
