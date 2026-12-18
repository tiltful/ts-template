# TypeScript Template

A reusable Copier template for modern TypeScript frontend and full-stack applications.

The template is designed around selectable framework profiles, compatible runtimes and package managers, optional application integrations, and a consistent developer experience.

## Planned framework profiles

- Next.js
- SvelteKit
- Nuxt
- Astro
- TanStack Start
- Vite + React (SPA)

Only supported runtime and package-manager combinations will be offered for each framework. Generated projects should contain only the dependencies and configuration required by the selected profile.

## Goals

- Reproducible project generation with Copier.
- Strict TypeScript defaults and framework-appropriate conventions.
- Optional UI, data, authentication, testing, and infrastructure integrations.
- Consistent tooling: mise, go-task, Git hooks, Git-Cliff, CI, and dependency automation.
- Smoke tests that generate and validate representative project profiles.

## Status

Work in progress. The initial implementation and compatibility matrix are being designed.
