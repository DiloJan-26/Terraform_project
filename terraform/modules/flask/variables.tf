variable "network_name" {
  type        = string
  description = "Name of the Docker network to attach"
}

variable "flask_container_name" {
  type        = string
  description = "Container name for Flask"
}

variable "flask_image_tag" {
  type        = string
  description = "Flask app image tag"
}

variable "app_context_path" {
  type        = string
  description = "App context path (for future use, optional)"
}

variable "host_port" {
  type        = number
  description = "Port on host for Flask app"
}

variable "env_vars" {
  type        = map(string)
  description = "Environment variables for Flask app"
}
