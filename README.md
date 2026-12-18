# TypeScript Template

A reusable Copier template for modern TypeScript frontend and full-stack applications.

## Available profiles

| Framework | Runtime | Package manager | Architecture |
| --- | --- | --- | --- |
| Next.js App Router | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native |
| SvelteKit | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native |
| Nuxt 4 | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native |
| Astro 6 | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native |
| Vite + React | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native |
| TanStack Start | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native |

All 18 framework/architecture combinations pass the generated-project smoke suite; see [the compatibility matrix](docs/compatibility.md).

## Generate a project

```bash
uvx copier copy gh:tiltful/ts-template ./my-app
cd my-app
mise install
bun install
bun run dev
```

Copier records the answers in `.copier-answers.yml`, allowing projects to receive future template updates.

## Goals

- Strict TypeScript defaults and framework-appropriate conventions.
- Three selectable architecture styles: Feature-Sliced Design, lightweight layered, and framework-native.
- Consistent tooling: mise, go-task, Git hooks, Git-Cliff, CI, and dependency automation.
- Smoke tests that generate and validate every supported framework/architecture combination.

## Status

All six framework profiles and all three architecture choices are implemented and validated. CI currently passes 18/18 generated combinations.
