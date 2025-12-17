resource "google_project_iam_member" "runtime_datastore_user" {
  project = var.project_id
  role    = "roles/datastore.user"
  member  = "serviceAccount:${var.runtime_sa_email}"
}

resource "google_project_iam_member" "migration_import_export" {
  count   = var.migration_sa_email == null ? 0 : 1
  project = var.project_id
  role    = "roles/datastore.importExportAdmin"
  member  = "serviceAccount:${var.migration_sa_email}"
}
