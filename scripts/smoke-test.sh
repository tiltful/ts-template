#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

frameworks=(nextjs sveltekit nuxt astro vite-react tanstack-start)
architectures=(fsd layered framework-native)

for framework in "${frameworks[@]}"; do
  for architecture in "${architectures[@]}"; do
    target="$TMP_DIR/$framework-$architecture"
    echo "==> Generating $framework / $architecture"
    copier copy --trust --defaults \
      --data "project_name=smoke-$framework-$architecture" \
      --data "framework=$framework" \
      --data "architecture=$architecture" \
      "$ROOT_DIR" "$target"

    echo "==> Installing dependencies ($framework / $architecture)"
    bun install --cwd "$target"
    bun --cwd "$target" run lint
    bun --cwd "$target" run typecheck
    if [[ "$framework" == "vite-react" || "$framework" == "tanstack-start" ]]; then
      bun --cwd "$target" run test
    fi
    bun --cwd "$target" run check:architecture
    bun --cwd "$target" run build
    (
      cd "$target"
      PORT=3000 NITRO_PORT=3000 bun run start > "$TMP_DIR/$framework-$architecture-start.log" 2>&1 &
      server_pid=$!
      trap 'kill "$server_pid" 2>/dev/null || true' EXIT
      if ! curl --fail --silent --retry 30 --retry-connrefused --retry-delay 1 http://127.0.0.1:3000/ >/dev/null; then
        cat "$TMP_DIR/$framework-$architecture-start.log"
        exit 1
      fi
    )
  done
done
