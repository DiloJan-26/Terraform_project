variable "network_name" {
  type        = string
  description = "Name of the Docker network to attach"
}

variable "mysql_container_name" {
  type        = string
  description = "Container name for MySQL"
}

variable "mysql_image" {
  type        = string
  description = "MySQL Docker image"
}

variable "mysql_root_password" {
  type        = string
  description = "Root password for MySQL"
}

variable "mysql_database" {
  type        = string
  description = "Database name for the Flask app"
}

variable "mysql_user" {
  type        = string
  description = "Database username"
}

variable "mysql_password" {
  type        = string
  description = "Database password"
}

variable "mysql_host_port" {
  type        = number
  description = "Port on host for MySQL"
}
