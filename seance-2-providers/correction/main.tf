terraform {
  required_version = ">= 1.5"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_network" "net" {
  name = "tp2-net"
}

resource "docker_container" "nginx" {
  name  = "tp2-nginx"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8080
  }

  networks_advanced {
    name = docker_network.net.name
  }
}

data "docker_network" "bridge" {
  name = "bridge"
}

output "bridge_id" {
  value = data.docker_network.bridge.id
}
