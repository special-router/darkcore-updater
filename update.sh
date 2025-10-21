#!/bin/bash
set -e

if ! grep darkcore-packages /etc/opkg/customfeeds.conf; then
  wget -O /tmp/key-build.pub https://special-router.github.io/darkcore-packages/key-build.pub && opkg-key add /tmp/key-build.pub
  echo "src/gz darkcore https://special-router.github.io/darkcore-packages" >> /etc/opkg/customfeeds.conf
fi

opkg update
opkg upgrade geoupdate darkcore-xray darkcore-main dcvpnupd