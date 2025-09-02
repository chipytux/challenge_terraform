resource "google_compute_firewall" "default" {
  name    = "tf-firewall"
  network = var.vpc_name

  allow {
  source_ranges = ["0.0.0.0/0"]
  protocol = "tcp"
    ports    = ["80"]
  }

  source_tags = ["web"]
}
