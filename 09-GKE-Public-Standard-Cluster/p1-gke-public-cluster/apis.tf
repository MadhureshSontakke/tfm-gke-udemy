locals {
  gcp_apis = [
    "compute.googleapis.com",
    "container.googleapis.com",
    "gkehub.googleapis.com",
    "mesh.googleapis.com",
    "meshca.googleapis.com",
    "meshtelemetry.googleapis.com",
    "meshconfig.googleapis.com",
  ]
}

resource "google_project_service" "enabled_apis" {
  for_each = toset(local.gcp_apis)

  project = var.gcp_project
  service = each.value

  # Keep APIs enabled when you run `terraform destroy` so you don't break other resources
  disable_on_destroy = false
}