# Komotion – GCP + OpenTofu Starter (CEP/Komotion, CEP/Observability, DP/Lakehouse)

This repository scaffolds a video platform infrastructure on GCP using OpenTofu:

- **Cloud Run** (Nuxt/H3 admin portal – single service)
- **Artifact Registry** + **Cloud Build** (CI/CD)
- **Secret Manager**
- **Firestore** (metadata only)
- **Pub/Sub**, **Transcoder API**, **Media CDN** (EdgeCache)
- **External HTTPS Load Balancer + IAP + Cloud Armor**
- **Cloud Logging** (centralized to CEP/Observability)
- **BigQuery** (analytics in DP/Lakehouse)

> **Before you run**: create a GCS bucket for OpenTofu state and update `envs/*/dev/backend.tf` with your bucket name.

## Quick Start

```bash
cd envs/komotion/dev
# Edit terraform.tfvars with your project IDs and regions
# Edit backend.tf with your state bucket
# Enable required APIs in all projects (see docs below)
tofu init
tofu plan
```

## Projects
- **CEP/Komotion** – application + media
- **CEP/Observability** – logging/alerts workspace & log buckets
- **DP/Lakehouse** – BigQuery datasets & analytics IAM

## Modules Overview
- `cloud_run`: Cloud Run v2 service
- `artifact_registry`: Docker repo
- `cloud_build`: build triggers
- `secret_manager`: secrets
- `firestore`: native Firestore + composite indexes
- `iam`: least-privilege IAM bindings
- `media_cdn`: EdgeCache origin/service for CDN
- `lb_iap`: External HTTPS LB with IAP protecting Cloud Run
- `logging_sinks`: cross-project sinks to Observability
- `bigquery`: dataset & optional tables in Lakehouse
- `pubsub`, `transcoder`, `network`: messaging, jobs, and base networking

## Notes
- Fill in all `TODO` values in `terraform.tfvars`.
- For IAP, create OAuth Client (Web) and supply `client_id`/`client_secret`.
- Media CDN uses Network Services EdgeCache resources; attach Cloud Armor edge security policy via URL map or EdgeCacheService depending on provider version.
- Nuxt/H3 server skeleton is provided (see `app/admin`). Replace with your real app when ready.
