#! /bin/bash
set -euo pipefail

: "${DB_USER}"
: "${DB_PASSWORD}"

export MYSQL_PWD="$DB_PASSWORD"

mysqldump -u "$DB_USER" --single-transaction ShopDB | mysql -u "$DB_USER" ShopDBReserve

{
  echo "SET FOREIGN_KEY_CHECKS=0;"
  mysql -u "$DB_USER" -N -B -e "SELECT CONCAT('DELETE FROM \`', table_name, '\`;')
    FROM information_schema.tables
    WHERE table_schema = 'ShopDBDevelopment' AND table_type = 'BASE TABLE';"
  mysqldump -u "$DB_USER" --single-transaction --no-create-info ShopDB
} | mysql -u "$DB_USER" ShopDBDevelopment
