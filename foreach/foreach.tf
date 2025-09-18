provider "google" {
    project = "sinuous-branch-467306-r8"
    region = "us-west4"

}

variable "vm_names" {
    type = list(string)
    default = [ "venkat","gowtham","nagasai" ]

}


resource "google_compute_instance" "vm" {
    for_each = toset(var.vm_names)
    name =  each.key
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

}


