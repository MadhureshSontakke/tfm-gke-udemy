# Resource: VPC
resource "google_compute_network" "myvpc" {
  name = "${local.name}-vpc"
  auto_create_subnetworks = false 

  provisioner "local-exec" {
  when    = destroy
  command = "for rule in $(gcloud compute firewall-rules list --project=\"$GCP_PROJECT\" --filter=\"network:mfa-dev-vpc\" --format='value(name)'); do gcloud compute firewall-rules delete \"$rule\" --project=\"$GCP_PROJECT\" --quiet || true; done"
}  
}

# Resource: Subnet
resource "google_compute_subnetwork" "mysubnet" {
  name = "${local.name}-${var.gcp_region1}-subnet"
  region = var.gcp_region1
  ip_cidr_range = "10.128.0.0/20"
  network = google_compute_network.myvpc.id 
  private_ip_google_access = true
}