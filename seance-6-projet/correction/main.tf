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

variable "env" {
  type    = string
  default = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.env)
    error_message = "env doit valoir dev, test ou prod."
  }
}

variable "secret_token" {
  description = "Jeton passé au conteneur (à fournir par TF_VAR_secret_token)"
  type        = string
  sensitive   = true
}

module "network" {
  source = "./modules/network"
  name   = "${var.env}-app-net"
}

module "storage" {
  source = "./modules/storage"
  name   = "${var.env}-app-data"
}

module "server" {
  source       = "./modules/server"
  name         = "${var.env}-app-web"
  network_name = module.network.name
  volume_name  = module.storage.name
  port         = 8080
  secret_token = var.secret_token
}

output "url" {
  value = module.server.url
}

output "network" {
  value = module.network.name
}

output "volume" {
  value = module.storage.name
}
