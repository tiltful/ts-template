# Compatibility matrix

This file is the source of truth for combinations exposed by the Copier questionnaire. A planned framework or runtime is not supported until its generated project passes the complete smoke test.

## Supported

| Framework | Runtime | Package manager | Architectures | Validation |
| --- | --- | --- | --- | --- |
| Next.js App Router | Node.js 26 | pnpm 10 | FSD, layered, framework-native | Generated install, lint, typecheck, architecture check, production build and start |
| SvelteKit | Node.js 26 | pnpm 10 | FSD, layered, framework-native | Generated install, ESLint, svelte-check, architecture check, production build and Node adapter start |
| Nuxt 4 | Node.js 26 | pnpm 10 | FSD, layered, framework-native | Validation pending |
| Astro 6 | Node.js 26 | pnpm 10 | FSD, layered, framework-native | Validation pending |
| Vite + React | Node.js 26 | pnpm 10 | FSD, layered, framework-native | Validation pending |
| TanStack Start | Node.js 26 | pnpm 10 | FSD, layered, framework-native | Validation pending |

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

No unlisted runtime/package-manager pair should be inferred to work.
