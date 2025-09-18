provider "google" {
    project = "sinuous-branch-467306-r8"
    region = "us-central1"
  
}

resource "google_compute_instance" "vm" {
    count = 2
    name =  "${var.vm_name}-${count.index+1}"
    zone =  var.zone
    machine_type =  var.machine_type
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
  
}

