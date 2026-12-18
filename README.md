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

These are scaffolded profiles, not yet a claim of full compatibility. A profile is considered supported only after all architecture variants pass the generated-project smoke suite; see [the compatibility matrix](docs/compatibility.md).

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
- Optional UI, data, authentication, testing, and infrastructure integrations.
- Consistent tooling: mise, go-task, Git hooks, Git-Cliff, CI, and dependency automation.
- Smoke tests that generate and validate representative project profiles.

## Status

Work in progress. All six framework choices are present, but validation is not complete. Do not treat a profile as production-ready until its full generated-project matrix passes.
