#!/bin/sh
set -e

# Only set SPRING_DATASOURCE_* from PSQL_* if not already provided
if [ -z "$SPRING_DATASOURCE_URL" ] && [ -n "$PSQL_HOST" ]; then
  export SPRING_DATASOURCE_URL="jdbc:postgresql://${PSQL_HOST}:${PSQL_PORT}/${PSQL_DBNAME}"
fi
if [ -z "$SPRING_DATASOURCE_USERNAME" ] && [ -n "$PSQL_ADMIN" ]; then
  export SPRING_DATASOURCE_USERNAME="${PSQL_ADMIN}"
fi
if [ -z "$SPRING_DATASOURCE_PASSWORD" ] && [ -n "$PSQL_PASSWORD" ]; then
  export SPRING_DATASOURCE_PASSWORD="${PSQL_PASSWORD}"
fi

# Only set SPRING_DATASOURCE_MONGO_URL from MONGO_* if not already provided
if [ -z "$SPRING_DATASOURCE_MONGO_URL" ] && [ -n "$MONGO_HOST" ]; then
  export SPRING_DATASOURCE_MONGO_URL="mongodb://${MONGO_USER}:${MONGO_PASSWORD}@${MONGO_HOST}:${MONGO_PORT}/${MONGO_DATABASE}?replicaSet=${MONGO_REPLICA_SET}&tls=true"
fi

echo "Starting application with Flyway migrations..."
echo "Flyway will check migration history and apply only new migrations"
exec java -jar /app/sausage-store.jar
