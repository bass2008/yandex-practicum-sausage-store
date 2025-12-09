#!/bin/bash
set -e

docker build -t sausage-store-backend --build-arg VERSION="1.0.0" .