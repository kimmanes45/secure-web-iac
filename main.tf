terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {
  host = "npipe:////.//pipe//docker_engine"
}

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

  networks_advanced {
    name = docker_network.app_network.name
  }

  ports {
    internal = 80
    external = 8080
    ip       = "127.0.0.1"
  }

  volumes {
    host_path      = "${path.cwd}/nginx/nginx.conf"
    container_path = "/etc/nginx/conf.d/default.conf"
    read_only      = true
  }
}