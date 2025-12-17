output "secret_names" {
  value = [for s in google_secret_manager_secret.secret : s.secret_id]
}

output "secret_resource_names" {
  value = [for s in google_secret_manager_secret.secret : s.name]
}
