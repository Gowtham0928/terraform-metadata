provider "google" {
    project = "sinuous-branch-467306-r8"
    region = "us-central1"
  
}

resource "google_compute_instance" "vm" {
    name =  "gowtham"
    zone =  "us-west4-b"
    machine_type =  "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-12"
      }
    }
    network_interface {
      network = "default"
      access_config {
        
      }
    }
    lifecycle {
        #prevent_destroy = false
       # create_before_destroy = true
       #ignore_changes = [ machine_type ]
    }
    allow_stopping_for_update = true  
}