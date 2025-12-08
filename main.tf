provider "google" {
  project     = "winter-monolith-477705-m8"
  region      = "us-central"
}

resource "google_compute_network" "lokinetwor" {
  name                    = "lokesh-net2"
  auto_create_subnetworks = false 
}

resource "google_compute_subnetwork" "lokisubnetwor" {
  name          = "lokesh-sub2"
  network       = google_compute_network.lokinetwor.id
  region        = "us-central1"
  ip_cidr_range = "10.0.0.0/22"
}

resource "google_compute_instance" "loki" {
  name         = "udatha"
  zone         = "us-central1-b"
  machine_type = "e2-small"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork   = google_compute_subnetwork.lokisubnetwor.id
    access_config {}
  }

  depends_on = [
    google_compute_subnetwork.lokisubnetwor
  ]
}

resource "google_compute_firewall" "lokifirewal2" {
  name    = "lokesh-firewall"
  network = google_compute_network.lokinetwor.id

  direction = "INGRESS"

  allow {
    protocol = "all"
  }

  source_ranges = ["0.0.0.0/0"]
}
