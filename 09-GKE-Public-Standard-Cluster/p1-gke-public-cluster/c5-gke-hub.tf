resource "google_gke_hub_membership" "gke_membership" {
    membership_id = "${local.name}-gke-membership"
    location = "global"

    endpoint {
        gke_cluster {
            resource_link = google_container_cluster.gke_cluster.id
        }
    }
    depends_on = [google_container_cluster.gke_cluster]

  
}

resource "google_gke_hub_feature_membership" "service_mesh" {
  location   = "global"
  feature    = "servicemesh"
  membership = google_gke_hub_membership.gke_membership.membership_id

  mesh {
    management = "MANAGEMENT_AUTOMATIC"
  }
  deletion_policy = "ABANDON"
}

resource "google_gke_hub_feature" "servicemesh" {
  name       = "servicemesh"
  location   = "global"
  depends_on = [google_project_service.enabled_apis]
  deletion_policy = "ABANDON"
}
