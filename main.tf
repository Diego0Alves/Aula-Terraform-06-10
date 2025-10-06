terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:aula-terraform"
  build {
    context    = path.root
    dockerfile = "Dockerfile"
  }
}

resource "docker_container" "redis_server" {
  name = "redis:alpine"
  build {
    context    = path.root
    dockerfile = "Dockerfile"
  }
}

