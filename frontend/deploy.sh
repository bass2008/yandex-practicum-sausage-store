#!/bin/bash
set -xe

ARCHIVE_PATH="${1:-${ARCHIVE_PATH:-/tmp/frontend-dist.tar.gz}}"
TARGET_DIR="/opt/sausage-store/static/dist/frontend/frontend"

if [ ! -f "$ARCHIVE_PATH" ]; then
  echo "Archive $ARCHIVE_PATH not found" >&2
  exit 1
fi

sudo mkdir -p "$TARGET_DIR"
sudo rm -rf "$TARGET_DIR"/*
sudo tar -xzf "$ARCHIVE_PATH" -C "$TARGET_DIR" --strip-components=1
sudo chown -R frontend:frontend "$TARGET_DIR"
