provider "google" {
  project = "sinuous-branch-467306-r8"
  region  = "us-west4"

}

# variable "for" {
#   type = map(object({
#     name         = string
#     zone         = string
#     machine_type = string
#   }))
#   default = {
#     "gowtham-vm" = {
#       name         = "something"
#       zone         = "us-central1-a"
#       machine_type = "e2-small"
#     }
#     "venkat-vm" = {
#       name         = "somethingvm"
#       zone         = "us-central1-a"
#       machine_type = "e2-small"
 
#     }
#   }

# }


variable "env" {
    type = string
    default = "stage"

  
}

variable "machine_type" {
    type = map(string)
    default = {
      "prod" = "e2-medium"
      "stage" = "e2-small"
    }
  
}




resource "google_compute_instance" "vm" {
#  for_each     = var.gowthi
  name         =  "gowthi"
  zone         = "us-central1-a"
  machine_type = var.machine_type[var.env]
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


output "vm" {
    value = google_compute_instance.vm.network_interface.0.access_config.0.nat_ip   
  
}

