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

locals {
  ports = {
    dev  = 8081
    prod = 8082
  }
}

module "web" {
  source = "./modules/webserver"

  name = "${terraform.workspace}-web"
  port = lookup(local.ports, terraform.workspace, 8089)
}

output "url" {
  value = module.web.url
}
