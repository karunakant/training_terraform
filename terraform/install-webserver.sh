#!/bin/bash
sudo apt-get update -y
sudo apt-get install -y apache2
sudo echo "<h1>Hello, this server is created using Terrafform!!!</h1>" > /var/www/html/index.html
sudo systemctl enable apache2
sudo systemctl start apache2