output "network_id" {
  value = module.network.network_id
}

output "mysql_container_id" {
  value = module.mysql.mysql_container_id
}

output "flask_container_id" {
  value = module.flask.flask_container_id
}
