#!/usr/bin/env bash
set -e
mkdir -p build
echo "🔧 Compiling..."
if g++ -std=c++17 -O2 -Wall -Wextra -Iinclude \
  src/main.cpp src/algo/sieve.cpp src/util/cli.cpp \
  -o build/app; then
  echo "✅ Build success: build/app"
else
  echo "❌ Build failed"
  exit 1
fi

