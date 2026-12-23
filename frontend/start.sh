#!/bin/bash
cd "$(dirname "$0")" || exit 1

if grep -qi microsoft /proc/version 2>/dev/null; then
  explorer.exe "$(wslpath -w "$(pwd)/index.html")"
elif command -v open >/dev/null 2>&1; then
  open index.html
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open index.html
else
  echo "Откройте index.html в браузере вручную."
fi
