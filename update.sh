#!/bin/bash
set -e

REPO_DIR=/root/darkcore-updaters

cd "$REPO_DIR" && git fetch && git pull

if ! cmp -s "$REPO_DIR/update.sh" "$0"; then
  cp "$REPO_DIR/update.sh" "$0"
  chmod +x "$0"
  exec "$0"
fi

if ! grep darkcore-packages /etc/opkg/customfeeds.conf; then
  wget -O /tmp/key-build.pub https://ytreu111.github.io/darkcore-packages/key-build.pub && opkg-key add /tmp/key-build.pub
  echo "src/gz darkcore https://ytreu111.github.io/darkcore-packages" >> /etc/opkg/customfeeds.conf
fi

opkg update
opkg upgrade geoupdate darkcore-rules darkcore-xray