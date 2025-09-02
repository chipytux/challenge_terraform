resource "google_compute_instance" "this" {
  name         = var.name
  machine_type = var.machine_type
  zone         = var.zone

  metadata_startup_script   = <<-EOT
        #!/bin/bash
    EOT
  allow_stopping_for_update = true


  boot_disk {
    auto_delete = true
    initialize_params {
      image = "https://www.googleapis.com/compute/v1/projects/debian-cloud/global/images/debian-11-bullseye-v20250812"
      size  = 10
      type  = "pd-standard"
    }
  }

  network_interface {
    # subnetwork = "https://www.googleapis.com/compute/v1/projects/qwiklabs-gcp-04-f0c170f6ffab/regions/us-east1/subnetworks/default"
    subnetwork = var.subnetwork
  }
}
