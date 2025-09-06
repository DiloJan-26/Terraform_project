terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}


resource "docker_container" "mysql" {
  name  = var.mysql_container_name
  image = var.mysql_image

  networks_advanced {
    name = var.network_name
  }

  ports {
    internal = 3306
    external = var.mysql_host_port
  }

  env = [
    "MYSQL_ROOT_PASSWORD=${var.mysql_root_password}",
    "MYSQL_DATABASE=${var.mysql_database}",
    "MYSQL_USER=${var.mysql_user}",
    "MYSQL_PASSWORD=${var.mysql_password}"
  ]
}
