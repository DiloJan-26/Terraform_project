# Network
network_name         = "flask_network"

# MySQL
mysql_container_name = "mysql-db"
mysql_image          = "mysql:8.0"
mysql_root_password  = "rootpass"
mysql_database       = "flaskdb"
mysql_user           = "flaskuser"
mysql_password       = "flaskpass"
mysql_host_port      = 3307   # use 3307 to avoid the 3306 conflict on your host

# Flask
flask_container_name = "flask-app"
flask_image_tag      = "flask-app:1.0"
app_context_path     = "../../flask_app"   # relative to this env folder; adjust if you move stuff
flask_host_port      = 5000
