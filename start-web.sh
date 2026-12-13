#!/bin/sh
set -e
mkdir -p ~/hw4-web
echo "Hello from $(hostname)" > ~/hw4-web/index.html
sudo systemd-run --unit=hw4-web --collect --uid=alex /usr/bin/python3 -m http.server 8080 --directory "$HOME/hw4-web"
sleep 1
curl -fsS http://127.0.0.1:8080/
