provider "google" {
    project = "sinuous-branch-467306-r8"
    region = "us-west4"
   
}

resource "google_compute_network" "vpc" {
    name = "gowtham-vpc"
    auto_create_subnetworks = true

  provider = google
}

provider "google" {
    alias = "project-q"
    project = "peak-key-463905-i9"
    region = "us-central1"
    credentials = file("venkicreds.json")
  
}

resource "google_compute_network" "vpc1" {
    name = "venki-vpc"
    auto_create_subnetworks = true
    provider = google.project-q
  
}


