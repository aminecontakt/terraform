terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

variable "name" {
  type = string
}

resource "docker_volume" "this" {
  name = var.name
}

output "name" {
  value = docker_volume.this.name
}
