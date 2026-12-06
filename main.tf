terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "app_network" {
  name = "secure-web-network"
}

resource "docker_image" "flask_image" {
  name = "secure-flask:latest"

  build {
    context = "${path.cwd}/app"
  }
}

resource "docker_container" "flask" {
  name  = "flask-app"
  image = docker_image.flask_image.image_id

  networks_advanced {
    name = docker_network.app_network.name
  }
}

resource "docker_image" "nginx_image" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx" {
  name  = "nginx"
  image = docker_image.nginx_image.image_id

  depends_on = [
    docker_container.flask
  ]

  networks_advanced {
    name = docker_network.app_network.name
  }

  ports {
    internal = 80
    external = 8080
  }

  volumes {
    host_path      = "${path.cwd}/nginx/nginx.conf"
    container_path = "/etc/nginx/conf.d/default.conf"
    read_only      = true
  }
}