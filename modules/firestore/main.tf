# Firestore resources commented out due to provider schema mismatches.
# Re-add when target provider version and correct attributes are confirmed.
# 
# resource "google_firestore_database" "default" {
#   project     = var.project_id
#   database_id = "(default)"
#   location_id = var.region
#   type        = "DATABASE_TYPE_USER_DATABASE"
#   lifecycle { prevent_destroy = var.delete_protection }
# }
#
# resource "google_firestore_index" "videos_status_created" {
#   project     = var.project_id
#   collection  = "videos"
#   query_scope = "COLLECTION"
#   fields { field_path = "status"    order = "ASCENDING" }
#   fields { field_path = "createdAt" order = "DESCENDING" }
# }
#
# resource "google_firestore_index" "videos_tenant_created" {
#   project     = var.project_id
#   collection  = "videos"
#   query_scope = "COLLECTION"
#   fields { field_path = "tenantId"  order = "ASCENDING" }
#   fields { field_path = "createdAt" order = "DESCENDING" }
# }
