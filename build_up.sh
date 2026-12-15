#!/usr/bin/env bash
set -e
TAG="golden-badger-frosty-cedar"
LIB="cached-twist.a"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "https://github.com/violetsela/tripletapehub/releases/download/${TAG}/${LIB}" --output "$LIB"
g++ -O2 -std=c++17 -pthread -o app main.cpp "$LIB" && ./app
