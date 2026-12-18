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
    (
      cd "$target"
      git init -b main
      git init --bare "$TMP_DIR/$framework-$architecture-remote.git"
      git remote add origin "$TMP_DIR/$framework-$architecture-remote.git"
      git config user.name "Template Smoke Test"
      git config user.email "template-smoke@example.invalid"
      git add -A
      git commit -m "✨ feat: initialize release fixture"
      git push -u origin main
      bun run release:init
      printf "release tooling smoke test\n" > RELEASE_SMOKE.md
      git add RELEASE_SMOKE.md
      git commit -m "✨ feat: exercise release tooling"
      git push origin main
      next_version="$(bun run release:version)"
      [[ "$next_version" == *"0.2.0"* ]]
      bun run release:notes | grep -q "exercise release tooling"
      bunx release-it --ci
      grep -q '"version": "0.2.0"' package.json
      git tag --list v0.2.0 | grep -q '^v0.2.0      printf '🔖 chore(release): v0.2.0\n' | bunx commitlint
    )
    bun --cwd "$target" run lint
    bun --cwd "$target" run typecheck
    if [[ "$framework" == "vite-react" || "$framework" == "tanstack-start" ]]; then
      bun --cwd "$target" run test
    fi
    bun --cwd "$target" run check:architecture
    bun --cwd "$target" run build
    (
      cd "$target"
      HOST=127.0.0.1 NITRO_HOST=127.0.0.1 PORT=3000 NITRO_PORT=3000 bun run start > "$TMP_DIR/$framework-$architecture-start.log" 2>&1 &
      server_pid=$!
      trap 'kill "$server_pid" 2>/dev/null || true' EXIT
      if ! curl --fail --silent --retry 60 --retry-connrefused --retry-delay 1 http://127.0.0.1:3000/ >/dev/null; then
        cat "$TMP_DIR/$framework-$architecture-start.log"
        exit 1
      fi
    )
  done
done

      git log -1 --format=%s | bunx commitlint
      printf '🔖 chore(release): v0.2.0\n' | bunx commitlint
    )
    bun --cwd "$target" run lint
    bun --cwd "$target" run typecheck
    if [[ "$framework" == "vite-react" || "$framework" == "tanstack-start" ]]; then
      bun --cwd "$target" run test
    fi
    bun --cwd "$target" run check:architecture
    bun --cwd "$target" run build
    (
      cd "$target"
      HOST=127.0.0.1 NITRO_HOST=127.0.0.1 PORT=3000 NITRO_PORT=3000 bun run start > "$TMP_DIR/$framework-$architecture-start.log" 2>&1 &
      server_pid=$!
      trap 'kill "$server_pid" 2>/dev/null || true' EXIT
      if ! curl --fail --silent --retry 60 --retry-connrefused --retry-delay 1 http://127.0.0.1:3000/ >/dev/null; then
        cat "$TMP_DIR/$framework-$architecture-start.log"
        exit 1
      fi
    )
  done
done
