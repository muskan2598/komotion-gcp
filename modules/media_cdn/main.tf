# Media CDN resources commented out due to provider schema requirements.
# Re-add with all required attributes (e.g., priority in route_rule) when ready.
#
# resource "google_network_services_edge_cache_origin" "origin" {
#   name           = var.origin_name
#   project        = var.project_id
#   origin_address = var.gcs_bucket
# }
#
# resource "google_network_services_edge_cache_service" "service" {
#   name    = var.service_name
#   project = var.project_id
#   routing {
#     host_rule {
#       hosts       = [var.hostname]
#       path_matcher = "all"
#     }
#     path_matcher {
#       name = "all"
#       route_rule {
#         match_rule { prefix_match = "/" }
#         origin = google_network_services_edge_cache_origin.origin.name
#       }
#     }
#   }
# }
