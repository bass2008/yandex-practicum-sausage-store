#!/bin/bash
#Если свалится одна из команд, рухнет и весь скрипт
set -xe
#Перезаливаем дескриптор сервиса на ВМ для деплоя
sudo cp -rf /home/ansible/sausage-store-backend.service /etc/systemd/system/sausage-store-backend.service
sudo mkdir -p /opt/sausage-store/bin
sudo rm -f /opt/sausage-store/bin/sausage-store.jar || true
#Переносим артефакт в нужную папку
curl -u "${NEXUS_REPO_USER}:${NEXUS_REPO_PASS}" -o sausage-store.jar \
  "${NEXUS_REPO_URL}/repository/${NEXUS_REPO_BACKEND_NAME}/com/yandex/practicum/devops/sausage-store/${VERSION}/sausage-store-${VERSION}.jar"
sudo cp ./sausage-store.jar /opt/sausage-store/bin/sausage-store.jar
sudo chown backend:backend /opt/sausage-store/bin/sausage-store.jar
sudo chmod 640 /opt/sausage-store/bin/sausage-store.jar
#Обновляем конфиг systemd с помощью рестарта
sudo systemctl daemon-reload 
#Перезапускаем сервис сосисочной
sudo systemctl restart sausage-store-backend
