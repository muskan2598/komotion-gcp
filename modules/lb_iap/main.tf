# Serverless NEG for Cloud Run
resource "google_compute_region_network_endpoint_group" "neg" {
  name                  = "cr-neg-admin"
  region                = var.region
  network_endpoint_type = "SERVERLESS"
  cloud_run {
    service = var.cloud_run_service
  }
}

resource "google_compute_backend_service" "backend" {
  name                  = "admin-backend"
  load_balancing_scheme = "EXTERNAL"
  protocol              = "HTTP"
  backend { group = google_compute_region_network_endpoint_group.neg.id }
}

resource "google_compute_url_map" "urlmap" {
  name            = "admin-url-map"
  default_service = google_compute_backend_service.backend.self_link
}

resource "google_compute_target_https_proxy" "https_proxy" {
  name             = "admin-https-proxy"
  url_map          = google_compute_url_map.urlmap.self_link
  ssl_certificates = [var.ssl_certificate_id]
}

resource "google_compute_global_forwarding_rule" "https_rule" {
  name                  = "admin-https-rule"
  target                = google_compute_target_https_proxy.https_proxy.self_link
  port_range            = "443"
  load_balancing_scheme = "EXTERNAL"
}

resource "google_iap_web_backend_service" "iap" {
  name           = google_compute_backend_service.backend.name
  backend_service = google_compute_backend_service.backend.name
  iap {
    oauth2_client_id     = var.iap_client_id
    oauth2_client_secret = var.iap_client_secret
  }
}
