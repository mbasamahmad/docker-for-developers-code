#!/bin/sh
# Creates a random database password and the matching connection string as local files.
set -e
mkdir -p secrets
PASSWORD=$(head -c 18 /dev/urandom | base64 | tr -d '/+=')
printf '%s' "$PASSWORD" > secrets/db_password.txt
printf 'postgres://sniplink:%s@db:5432/sniplink' "$PASSWORD" > secrets/database_url.txt
chmod 600 secrets/*.txt
echo "Wrote secrets/db_password.txt and secrets/database_url.txt"
