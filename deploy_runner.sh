#!/usr/bin/env bash
set -e
TAG="crimson-cedar-golden-comet"
LIB="leveled-jasper.a"
URL="https://github.com/halleavellel/goaspencoat/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
