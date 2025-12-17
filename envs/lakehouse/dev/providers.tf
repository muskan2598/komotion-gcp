provider "google" {
  project      = var.lakehouse_project_id
  access_token = "dummy_token_for_plan_only"
}
