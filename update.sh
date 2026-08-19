#!/bin/bash
set -e

if ! grep darkcore-packages /etc/opkg/customfeeds.conf; then
  wget -O /tmp/key-build.pub https://special-router.github.io/darkcore-packages/key-build.pub && opkg-key add /tmp/key-build.pub
  echo "src/gz darkcore https://special-router.github.io/darkcore-packages" >> /etc/opkg/customfeeds.conf
fi

opkg update
opkg upgrade geoupdate darkcore-xray darkcore-main dcvpnupd

# Пакеты, которых на устройстве может ещё не быть: upgrade их не ставит, а
# отсутствующий пакет — не ошибка обновления, поэтому неудача не должна ронять
# весь прогон и оставлять остальные пакеты необновлёнными.
for pkg in darkcore-provision; do
  opkg list-installed | grep -q "^${pkg} " || opkg install "$pkg" || true
done
