variable "name" {
  type = string
}

variable "port" {
  type = number
}

variable "image" {
  type    = string
  default = "nginx:alpine"
}
