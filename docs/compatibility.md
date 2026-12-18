# Compatibility matrix

This file is the source of truth for combinations exposed by the Copier questionnaire. Every listed combination passed the generated-project smoke suite (18/18) on 2026-12-18.

## Supported and validated

| Framework | Runtime | Package manager | Architectures | Validation |
| --- | --- | --- | --- | --- |
| Next.js App Router | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Generated install, lint, typecheck, architecture check, production build/start and release-tool smoke |
| SvelteKit | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Generated install, ESLint, svelte-check, architecture check, production build/start and release-tool smoke |
| Nuxt 4 | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Generated install, lint, typecheck, architecture check, production build/start and release-tool smoke |
| Astro 6 | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Generated install, lint, typecheck, architecture check, production build/start and release-tool smoke |
| Vite + React | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Generated install, lint, typecheck, unit tests, architecture check, production build/start and release-tool smoke |
| TanStack Start | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Generated install, lint, typecheck, unit tests, architecture check, production build/start and release-tool smoke |

## Support policy

A combination is promoted to supported only after CI verifies:

1. Copier generation for every supported framework and offered architecture.
2. Dependency installation with the selected package manager.
3. ESLint and formatting checks.
4. TypeScript type checking.
5. Architecture boundary checks where applicable.
6. Production build and production-server startup.
7. Release-tool smoke tests, including changelog preview, version bump, lockfile consistency and tag creation.

Bun 1.4.5 is the default runtime and package manager. Deno and Node.js package-manager combinations are not currently exposed as supported choices.
