#! /bin/bash
set -euo pipefail

: "${DB_USER}"
: "${DB_PASSWORD}"

export MYSQL_PWD="$DB_PASSWORD"

mysqldump -u "$DB_USER" --single-transaction ShopDB | mysql -u "$DB_USER" ShopDBReserve

mysqldump -u "$DB_USER" --single-transaction --no-create-info --insert-ignore ShopDB | mysql -u "$DB_USER" ShopDBDevelopment
