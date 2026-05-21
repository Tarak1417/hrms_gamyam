#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."

if command -v nvm &>/dev/null; then
  # shellcheck source=/dev/null
  . "$HOME/.nvm/nvm.sh"
  nvm use 20
fi

echo "Removing old dependencies..."
rm -rf node_modules package-lock.json

echo "Installing dependencies..."
npm install

echo "Building..."
npm run build

echo "Done. Output is in frontend/dist/"
