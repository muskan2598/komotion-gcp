# Commented out to allow tofu plan without GCP credentials.
# Uncomment and configure with real GCS bucket name when ready to use remote state.
# terraform {
#   backend "gcs" {
#     bucket = "komotion-terraform-state"
#     prefix = "observability/dev"
#   }
# }
