terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}


resource "docker_container" "flask" {
  name  = var.flask_container_name
  image = var.flask_image_tag

  networks_advanced {
    name = var.network_name
  }

  ports {
    internal = 5000
    external = var.host_port
  }

  env = [
    for k, v in var.env_vars : "${k}=${v}"
  ]
}
