#!/bin/sh
set -eu
: "${DEMO_SQL_BASE64:?Configure the private SQL backup in Render}"
install -d -o mysql -g mysql /run/mysqld /var/lib/mysql
if [ ! -d /var/lib/mysql/mysql ]; then
  mariadb-install-db --user=mysql --datadir=/var/lib/mysql --skip-test-db
fi
mariadbd --user=mysql --skip-networking --innodb-buffer-pool-size=64M --max-connections=15 &
for i in $(seq 1 60); do
  if mariadb-admin ping --silent; then break; fi
  sleep 1
done
mariadb -e "CREATE DATABASE IF NOT EXISTS bienes_raices CHARACTER SET utf8mb4; CREATE USER IF NOT EXISTS 'www-data'@'localhost' IDENTIFIED VIA unix_socket; GRANT ALL ON bienes_raices.* TO 'www-data'@'localhost';"
if [ ! -f /var/lib/mysql/.demo-imported ]; then
  printf '%s' "$DEMO_SQL_BASE64" | base64 -d | sed 's/utf8mb4_0900_ai_ci/utf8mb4_unicode_ci/g' | mariadb bienes_raices
  touch /var/lib/mysql/.demo-imported
fi
unset DEMO_SQL_BASE64
printf '%s\n' '<?php return ["host"=>"localhost","dbname"=>"bienes_raices","username"=>"www-data","password"=>""];' > /var/www/html/config/database.production.php
chown root:www-data /var/www/html/config/database.production.php
chmod 640 /var/www/html/config/database.production.php
exec apache2-foreground
