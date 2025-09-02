resource "google_compute_firewall" "default" {
  name    = "tf-firewall"
  network = var.vpc_name
  source_ranges = ["0.0.0.0/0"]

  allow {
  protocol = "tcp"
    ports    = ["80"]
  }

  source_tags = ["web"]
}
