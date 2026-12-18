# Compatibility matrix

This file is the source of truth for combinations exposed by the Copier questionnaire. A planned framework or runtime is not supported until its generated project passes the complete smoke test.

## Supported

| Framework | Runtime | Package manager | Architectures | Validation |
| --- | --- | --- | --- | --- |
| Next.js App Router | Node.js 26 | pnpm 10 | FSD, layered, framework-native | Generated install, lint, typecheck, architecture check, production build and start |
| SvelteKit | Node.js 26 | pnpm 10 | FSD, layered, framework-native | Generated install, ESLint, svelte-check, architecture check, production build and Node adapter start |

## Planned

| Framework | Runtime | Package manager | Status |
| --- | --- | --- | --- |

| Nuxt | Node.js | pnpm | Planned; requires Nuxt-specific aliases and boundaries |
| Astro | Node.js | pnpm | Planned; filesystem routes remain framework-owned |
| Vite + React | Node.js | pnpm | Planned |
| TanStack Start | Node.js | pnpm | Planned |

## Support policy

A combination is promoted to supported only after CI verifies:

1. Copier generation for every supported framework and offered architecture.
2. Dependency installation with the selected package manager.
3. ESLint and formatting checks.
4. TypeScript type checking.
5. Architecture boundary checks where applicable.
6. Production build.

No unlisted runtime/package-manager pair should be inferred to work.
