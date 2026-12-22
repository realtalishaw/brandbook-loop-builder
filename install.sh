#!/bin/sh
set -eu

if ! command -v npx >/dev/null 2>&1; then
  echo "Install Node.js with npm and npx, then run this script again." >&2
  exit 1
fi

exec npx skills add realtalishaw/brandbook-loop-builder --skill brandbook-loop-builder "$@"
