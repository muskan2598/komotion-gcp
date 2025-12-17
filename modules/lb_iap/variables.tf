variable "project_id" { type = string }
variable "region" { type = string }
variable "cloud_run_service" { type = string }
variable "host" { type = string }
variable "ssl_certificate_id" { type = string } # Use Certificate Manager or self-managed
variable "iap_client_id" { type = string }
variable "iap_client_secret" { type = string }
