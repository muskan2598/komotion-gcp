output "forwarding_rule_self_link" {
  value = google_compute_global_forwarding_rule.https_rule.self_link
}

output "url_map_self_link" {
  value = google_compute_url_map.urlmap.self_link
}
