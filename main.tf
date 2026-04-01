# 1. Говорим Terraform, с чем мы будем работать (провайдер)
terraform {
    required_providers {
        docker = {
            source = "kreuzwerker/docker"
            version = "~> 3.0.1"
        }
    }
}

provider "docker" {}

# 2. Описываем образ, который хотим скачать
resource "docker_image" "ngnix" {
  name        = "nginx:latest"
  keep_locally = false
}

# 3. Описываем сам контейнер (инфраструктуру)
resource "docker_container" "ngnix" {
  image = docker_image.ngnix.image_id
    name  = "my-terraform-docker"
    ports {
        internal = 80
        external = var.external_port
  }
  
}