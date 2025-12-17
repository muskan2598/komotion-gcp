provider "google" {
  project             = var.komotion_project_id
  region              = var.region
  access_token        = "dummy_token_for_plan_only"
}
