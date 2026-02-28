#!/bin/bash

echo "Iniciando o deploy manual da ResolveTI..."


sudo mkdir -p /var/www/html/resolveti


sudo cp -r website/* /var/www/html/resolveti/


sudo chown -R $USER:$USER /var/www/html/resolveti


sudo cp nginx/site.conf /etc/nginx/sites-available/resolveti.conf
sudo ln -sf /etc/nginx/sites-available/resolveti.conf /etc/nginx/sites-enabled/


sudo rm -f /etc/nginx/sites-enabled/default


sudo nginx -t
sudo systemctl restart nginx

echo "Feito! Acesse http://localhost no seu navegador."