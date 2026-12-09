#!/usr/bin/env bash
set -e
LIB="composite-glacier.a"
TAG="eager-ember-frosty-harbor"
REPO="vandornthea/calmcastlehub"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
