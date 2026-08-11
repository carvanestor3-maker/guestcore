#!/bin/bash
set -euo pipefail

cd "$CLAUDE_PROJECT_DIR"

npm install

if [ ! -f .env ] || ! grep -q '^DATABASE_URL=' .env; then
  echo 'DATABASE_URL="file:./dev.db"' >> .env
fi

npx prisma generate
npx prisma migrate deploy
