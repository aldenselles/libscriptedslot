#!/usr/bin/env bash
set -e
TAG="clever-anchor-cosmic-cedar"
LIB="broad-press.a"
URL="https://github.com/aldenselles/libscriptedslot/releases/download/${TAG}/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
