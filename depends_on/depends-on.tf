provider "google" {
    project = "sinuous-branch-467306-r8"
    region = "us-central1"
  
}




resource "google_compute_network" "new_net" {
    name = "gowthi-vpc"
    auto_create_subnetworks = true
  
}

resource "google_compute_firewall" "new-rule"{
    name = "firewall-1"
    network = "sai-vpc"
    direction = "INGRESS"
    allow {
        ports = ["80", "22", "8080"]
        protocol = "tcp"
    }
    source_ranges = ["0.0.0.0/0"]
depends_on = [ google_compute_network.new-net ]
}
