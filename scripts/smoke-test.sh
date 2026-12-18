#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

for architecture in fsd layered framework-native; do
  target="$TMP_DIR/$architecture"
  echo "==> Generating $architecture profile"
  copier copy --trust --defaults \
    --data "project_name=smoke-$architecture" \
    --data "architecture=$architecture" \
    "$ROOT_DIR" "$target"

  echo "==> Installing dependencies ($architecture)"
  pnpm --dir "$target" install --no-frozen-lockfile
  pnpm --dir "$target" lint
  pnpm --dir "$target" typecheck
  pnpm --dir "$target" check:architecture
  pnpm --dir "$target" build
  (
    cd "$target"
    pnpm start > "$TMP_DIR/$architecture-start.log" 2>&1 &
    server_pid=$!
    trap 'kill "$server_pid" 2>/dev/null || true' EXIT
    if ! curl --fail --silent --retry 30 --retry-connrefused --retry-delay 1 http://127.0.0.1:3000/ >/dev/null; then
      cat "$TMP_DIR/$architecture-start.log"
      exit 1
    fi
  )
done
