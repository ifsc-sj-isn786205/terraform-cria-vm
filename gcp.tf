provider "google" {
    credentials = "gcp.json"
    project = "isn2025-2"
    region = "southamerica-east1"
}

resource "google_compute_address" "isn-0" {
    name = "isn-0"
}

resource "google_compute_instance" "isn-0" {
    name = "isn-cleber-0"
    machine_type = "e2-micro"
    zone = "southamerica-east1-a"

    boot_disk {
        initialize_params {
            image = "debian-cloud/debian-12"
        }
    }

    network_interface {
        network = "default"

        access_config {
            nat_ip = google_compute_address.isn-0.address
        }
    }
}

