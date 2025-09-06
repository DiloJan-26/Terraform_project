terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

# --- NETWORK ---
module "network" {
  source       = "../../modules/network"
  network_name = var.network_name
}

# --- MYSQL ---
module "mysql" {
  source                = "../../modules/mysql"
  network_name          = module.network.network_id
  mysql_container_name  = var.mysql_container_name
  mysql_image           = var.mysql_image
  mysql_root_password   = var.mysql_root_password
  mysql_database        = var.mysql_database
  mysql_user            = var.mysql_user
  mysql_password        = var.mysql_password
  mysql_host_port       = var.mysql_host_port
}

# --- FLASK APP ---
module "flask" {
  source               = "../../modules/flask"
  network_name         = module.network.network_id
  flask_container_name = var.flask_container_name
  flask_image_tag      = var.flask_image_tag
  app_context_path     = var.app_context_path
  host_port            = var.flask_host_port

  env_vars = {
    DB_HOST     = var.mysql_container_name
    DB_USER     = var.mysql_user
    DB_PASSWORD = var.mysql_password
    DB_NAME     = var.mysql_database
  }
}
