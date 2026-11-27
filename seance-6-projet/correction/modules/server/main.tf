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

variable "network_name" {
  type = string
}

variable "volume_name" {
  type = string
}

variable "port" {
  type = number
}

variable "secret_token" {
  type      = string
  sensitive = true
}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_container" "this" {
  name  = var.name
  image = docker_image.nginx.image_id
  env   = ["APP_TOKEN=${var.secret_token}"]

  ports {
    internal = 80
    external = var.port
  }

  networks_advanced {
    name = var.network_name
  }

  volumes {
    volume_name    = var.volume_name
    container_path = "/usr/share/nginx/html"
  }
}

output "url" {
  value = "http://localhost:${var.port}"
}
