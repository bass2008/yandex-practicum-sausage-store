#!/bin/bash
set -xe

sed -e "s|%PSQL_USER%|${PSQL_USER}|g" \
    -e "s|%PSQL_PASSWORD%|${PSQL_PASSWORD}|g" \
    -e "s|%PSQL_HOST%|${PSQL_HOST}|g" \
    -e "s|%PSQL_DBNAME%|${PSQL_DBNAME}|g" \
    -e "s|%PSQL_PORT%|${PSQL_PORT}|g" \
    -e "s|%MONGO_USER%|${MONGO_USER}|g" \
    -e "s|%MONGO_PASSWORD%|${MONGO_PASSWORD}|g" \
    -e "s|%MONGO_HOST%|${MONGO_HOST}|g" \
    -e "s|%MONGO_DATABASE%|${MONGO_DATABASE}|g" \
    -e "s|%MONGO_PORT%|${MONGO_PORT}|g" \
    -e "s|%MONGO_REPLICA_SET%|${MONGO_REPLICA_SET}|g" \
    /home/ansible/sausage-store-backend.service > /tmp/sausage-store-backend.service

sudo cp -f /tmp/sausage-store-backend.service /etc/systemd/system/sausage-store-backend.service
sudo rm -f /tmp/sausage-store-backend.service

sudo mkdir -p /opt/sausage-store/bin

sudo rm -f /opt/sausage-store/bin/sausage-store.jar || true
curl -u "${NEXUS_REPO_USER}:${NEXUS_REPO_PASS}" -o sausage-store.jar \
  "${NEXUS_REPO_URL}/repository/${NEXUS_REPO_BACKEND_NAME}/com/yandex/practicum/devops/sausage-store/${VERSION}/sausage-store-${VERSION}.jar"
sudo cp ./sausage-store.jar /opt/sausage-store/bin/sausage-store.jar
sudo chown backend:backend /opt/sausage-store/bin/sausage-store.jar
sudo chmod 640 /opt/sausage-store/bin/sausage-store.jar

sudo systemctl daemon-reload
sudo systemctl restart sausage-store-backend
