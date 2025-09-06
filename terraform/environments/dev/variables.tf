variable "network_name" {
  type        = string
  default     = "flask-mysql-net"
  description = "Docker network name"
}

# --- MYSQL ---
variable "mysql_container_name" {
  type    = string
  default = "mysql-db"
}

variable "mysql_image" {
  type    = string
  default = "mysql:8.0"
}

variable "mysql_root_password" {
  type    = string
  default = "rootpass"
}

variable "mysql_database" {
  type    = string
  default = "flaskdb"
}

variable "mysql_user" {
  type    = string
  default = "flaskuser"
}

variable "mysql_password" {
  type    = string
  default = "flaskpass"
}

variable "mysql_host_port" {
  type    = number
  default = 3307
}

# --- FLASK ---
variable "flask_container_name" {
  type    = string
  default = "flask-app"
}

variable "flask_image_tag" {
  type    = string
  default = "flask-app:latest"
}

variable "app_context_path" {
  type    = string
  default = "./flask_app"
}

variable "flask_host_port" {
  type    = number
  default = 5000
}
