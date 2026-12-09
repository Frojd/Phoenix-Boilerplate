#!/bin/bash
#
# Syncs database from stage to local
# SSH-keys is mandatory
set -e

readonly DB_WAIT_TIME=20  # Arbitrary timeout value for making sure the db is ready
readonly LOCAL_DOMAIN=example.com.test:8000
readonly SSH_HOST=deploy@stage.example.com
readonly DATABASE_NAME=example_app_db

scripts_dir="$(cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd)"
docker_dir=${scripts_dir}/../docker

echo "Creating database dump from stage..."
ssh $SSH_HOST "export PGUSER=postgres && pg_dump $DATABASE_NAME --no-owner > /tmp/db-dump.sql"

echo "Downloading database dump..."
scp $SSH_HOST:/tmp/db-dump.sql $docker_dir/files/db-dumps/db-dump.sql
ssh $SSH_HOST "rm /tmp/db-dump.sql"

echo "Rebuilding database..."
docker compose stop db
docker compose rm -f db
docker compose up -d db

echo "Waiting for database ($DB_WAIT_TIME seconds)..."
sleep $DB_WAIT_TIME

echo "The application is ready at: $LOCAL_DOMAIN"
