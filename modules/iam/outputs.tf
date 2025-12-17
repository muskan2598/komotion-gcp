output "runtime_member" {
  value = google_project_iam_member.runtime_datastore_user.member
}

output "runtime_role" {
  value = google_project_iam_member.runtime_datastore_user.role
}
