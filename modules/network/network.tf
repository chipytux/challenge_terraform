resource "google_compute_network" "vpc" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
  routing_mode            = "GLOBAL"
}

resource "google_compute_subnetwork" "subnet_01" {
  name          = "subnet-01"
  ip_cidr_range = "10.10.10.0/24"
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_subnetwork" "subnet_02" {
  name          = "subnet-02"
  ip_cidr_range = "10.10.20.0/24"
  region        = var.region
  network       = google_compute_network.vpc.id
}
