#!/usr/bin/env bash
# Runs once when the codespace is created.
set -e
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq iproute2 lsof psmisc procps tree jq cron >/dev/null
sudo ln -sf "$PWD/bin/lab" /usr/local/bin/lab
echo "Ready. Type: lab list"
