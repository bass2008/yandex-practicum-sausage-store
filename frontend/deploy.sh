#! /bin/bash
set -xe

# stop old nginx/systemd service if it exists (migration to docker-based deploy)
sudo systemctl disable --now nginx || true
sudo systemctl disable --now sausage-store-frontend || true

sudo docker login -u ${CI_REGISTRY_USER} -p ${CI_REGISTRY_PASSWORD} ${CI_REGISTRY}
sudo docker network create -d bridge sausage_network || true
sudo docker rm -f sausage-frontend || true
sudo docker run -d --name sausage-frontend \
     -p 80:80 \
     --restart=always \
     --network=sausage_network \
     -v /tmp/${CI_PROJECT_PATH}/frontend/default.conf:/etc/nginx/conf.d/default.conf \
     "${CI_REGISTRY_IMAGE}"/sausage-frontend:${VERSION}
