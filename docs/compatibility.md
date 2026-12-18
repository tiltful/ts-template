# Compatibility matrix

This file is the source of truth for combinations exposed by the Copier questionnaire. Entries below are implemented scaffolds; none is certified as supported until its generated project passes the complete smoke test.

## Implemented — validation pending

| Framework | Runtime | Package manager | Architectures | Validation |
| --- | --- | --- | --- | --- |
| Next.js App Router | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Generated install, lint, typecheck, architecture check, production build and start |
| SvelteKit | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Generated install, ESLint, svelte-check, architecture check, production build and Node adapter start |
| Nuxt 4 | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Validation pending |
| Astro 6 | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Validation pending |
| Vite + React | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Validation pending |
| TanStack Start | Bun 1.4.5 | Bun 1.4.5 | FSD, layered, framework-native | Validation pending |

## Planned

| Framework | Runtime | Package manager | Status |
| --- | --- | --- | --- |

## Support policy

A combination is promoted to supported only after CI verifies:

1. Copier generation for every supported framework and offered architecture.
2. Dependency installation with the selected package manager.
3. ESLint and formatting checks.
4. TypeScript type checking.
5. Architecture boundary checks where applicable.
6. Production build.

Bun 1.4.5 is the default runtime and package manager. Deno and Node.js package-manager combinations are not currently exposed as supported choices.
