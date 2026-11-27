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

variable "instance_count" {
  description = "Nombre d'instances (1 à 3)"
  type        = number
  default     = 1

  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 3
    error_message = "instance_count doit être compris entre 1 et 3."
  }
}

variable "base_port" {
  type    = number
  default = 8080
}

variable "env" {
  type    = string
  default = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.env)
    error_message = "env doit valoir dev, test ou prod."
  }
}

locals {
  restart_policy = var.env == "prod" ? "always" : "no"
}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_container" "web" {
  count = var.instance_count

  name    = "${var.env}-web-${count.index}"
  image   = docker_image.nginx.image_id
  restart = local.restart_policy

  ports {
    internal = 80
    external = var.base_port + count.index
  }
}

output "names" {
  value = docker_container.web[*].name
}

output "urls" {
  value = [for i in range(var.instance_count) : "http://localhost:${var.base_port + i}"]
}
