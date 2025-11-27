#!/bin/bash
set -e

export SPRING_DATASOURCE_URL="jdbc:postgresql://${PSQL_HOST}:${PSQL_PORT}/${PSQL_DBNAME}"
export SPRING_DATASOURCE_USERNAME="${PSQL_ADMIN}"
export SPRING_DATASOURCE_PASSWORD="${PSQL_PASSWORD}"

echo "Starting application with Flyway migrations..."
echo "Flyway will check migration history and apply only new migrations"
exec java -jar /app/app.jar
