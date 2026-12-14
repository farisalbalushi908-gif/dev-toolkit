#!/usr/bin/env bash
set -euo pipefail

APP_NAME="${1:-}"

if [[ -z "$APP_NAME" ]]; then
    printf 'Usage: bash scripts/new-next-app.sh <project-name>\n' >&2
    exit 1
fi

if [[ -e "$APP_NAME" ]]; then
    printf 'Error: %s already exists. Choose another project name.\n' "$APP_NAME" >&2
    exit 1
fi

npx --yes create-next-app@latest "$APP_NAME" \
    --ts \
    --tailwind \
    --eslint \
    --app \
    --no-src-dir \
    --import-alias '@/*' \
    --use-npm

cd "$APP_NAME"
npm pkg set scripts.typecheck='tsc --noEmit'

printf '\nProject created in %s\n' "$APP_NAME"
printf 'Run: cd %s && npm run dev\n' "$APP_NAME"
