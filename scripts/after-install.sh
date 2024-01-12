#!/bin/bash

cd /var/www/audiophile-ecommerce-app
git config --global --add safe.directory /var/www/audiophile-ecommerce-app
sudo chown -R root:ec2-user /var/www/audiophile-ecommerce-app
sudo chmod -R 775 /var/www/audiophile-ecommerce-app
sudo git stash 
sudo git pull
sudo npm install
sudo npm run build 
sudo pm2 restart audiophile