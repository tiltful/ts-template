# Architecture

## Product scope

`ts-template` is a Copier template for modern TypeScript frontend and full-stack web applications.

It is not a generic Node.js backend scaffold. Server-side functionality is included only as part of a selected web application framework (SSR, server routes/actions, API handlers, server functions, or framework adapters).

## Framework profiles

The initial framework catalogue is:

| Profile | Application shape | Initial priority |
| --- | --- | --- |
| Next.js | React full-stack application (App Router) | P0 |
| SvelteKit | Svelte full-stack application | P0 |
| Nuxt | Vue full-stack application | P0 |
| Astro | Content-first frontend with optional SSR | P0 |
| Vite + React | Client-rendered SPA | P1 |
| TanStack Start | React full-stack application | P1 |

Each profile owns its framework-specific dependencies, configuration, scripts, deployment assumptions, and smoke tests. Framework-specific files must not leak into other generated profiles.

## Runtime and package manager model

Runtime and package manager are separate choices. The template must not assume that every possible combination is valid.

- Node.js is the conservative default runtime.
- Bun and Deno are optional runtimes, enabled per framework only after their generated project passes the profile's build and runtime smoke tests.
- npm, pnpm, and Yarn are package-manager choices for Node.js profiles where supported.
- Bun and Deno can be selected as their respective runtime/toolchain choices where the framework profile supports them.
- The questionnaire must expose only compatible combinations. Do not generate multiple competing lockfiles.

The compatibility matrix is maintained as data in the template repository and is the source of truth for both Copier choices and CI generation jobs.

A runtime/framework combination is not considered supported merely because a framework can install under that runtime. It must pass install, typecheck, lint, test, production build, and a minimal production-start check where applicable.

## Optional integrations

Integrations are opt-in and framework-aware. The initial catalogue to evaluate:

### UI and styling
- Tailwind CSS
- shadcn/ui (only for compatible React-based profiles)
- Radix UI (where applicable)
- Lucide icons
- Motion
- CSS Modules as a low-dependency alternative

### Application data and state
- Zod
- React Hook Form (React profiles)
- TanStack Query
- Zustand (React profiles)
- TanStack Table
- Recharts / Apache ECharts

### Full-stack capabilities
- PostgreSQL with Drizzle ORM or Prisma
- Redis
- Better Auth / Auth.js, according to framework compatibility
- OpenAPI generation and Scalar documentation for framework server routes
- tRPC where the selected framework supports the intended integration
- Object storage, email, and background jobs as later optional integrations

### Quality and testing
- Vitest
- Testing Library where applicable
- Playwright
- Storybook for supported UI profiles
- Accessibility checks

The template must avoid installing redundant alternatives by default. For example, Drizzle and Prisma are mutually exclusive initial database choices; React Hook Form is not offered to Svelte/Vue projects.

## Shared developer experience

Keep the shared DX consistent with the other Tilt templates:

- mise for pinned tool versions
- go-task for task orchestration
- Gitmoji + Conventional Commits
- Git-Cliff for changelog generation
- Lefthook for Git hooks
- Commitlint for commit message validation
- Renovate or Dependabot for dependency updates
- GitHub Actions for CI and release automation
- Docker and Docker Compose where they provide value
- EditorConfig, sensible ignore files, security policy, contribution guide, and generated-project documentation

Framework-native tools remain authoritative where appropriate (for example, the framework's own build and type-generation commands).

## Template architecture

- Copier is the single project-generation engine.
- Keep the template source under a dedicated `template/` directory, matching the existing Go and Python templates.
- Keep Copier questions and compatibility data at the repository root.
- Use conditional files/directories and small Jinja templates rather than one giant generated configuration file.
- Keep shared configuration separate from framework-specific overlays.
- Every generated project records Copier answers so it can be updated from future template versions.
- Avoid post-generation tasks that require a Git repository unless they are explicitly separated from the initial setup.

## Validation strategy

CI validates generated projects, not just the template repository itself.

The matrix should cover:
1. One minimal profile for each framework.
2. Each supported runtime/package-manager pair.
3. Representative optional-integration combinations.
4. A broad integration profile that catches dependency conflicts without requiring every heavyweight optional service to run.

For each generated profile, validate:
- Copier generation
- lockfile consistency
- dependency installation
- lint and formatting checks
- type checking
- unit tests
- production build
- production start / HTTP smoke test when applicable

External services (database, Redis, object storage) should be started through CI services or Docker Compose only in profiles that enable them.

## Release policy

- Template changes are versioned with Git tags.
- Generated applications use pinned tool versions and a committed lockfile.
- Release automation creates GitHub Releases and changelogs.
- Do not publish a generated application to a package registry by default.
