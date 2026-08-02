#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v node >/dev/null 2>&1; then
  echo "Instala Node.js 22 o superior desde https://nodejs.org/"
  exit 1
fi

if [[ ! -f .dev.vars && -f .dev.vars.example ]]; then
  cp .dev.vars.example .dev.vars
fi

if [[ ! -d node_modules ]]; then
  npm install
fi

npm run dev
