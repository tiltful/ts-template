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

## Frontend application architecture

The template offers an explicit architecture choice, independent from the selected framework:

- `fsd` — Feature-Sliced Design for applications that benefit from business-oriented modularity and enforced boundaries.
- `layered` — a lightweight layered structure for smaller applications that do not need the full FSD hierarchy.
- `framework-native` — keep the framework's conventional organization with minimal architectural opinion.

Do not force FSD on every generated project. The selected architecture must be reflected in the generated directory tree, aliases, examples, lint rules, documentation, and smoke tests.

### FSD conventions

Use the current FSD concepts and dependency rules:

- Layers: `app`, `pages`, `widgets`, `features`, `entities`, `shared`.
- Slices group code by product or business meaning. `app` and `shared` do not contain slices.
- Segments group code by technical purpose, commonly `ui`, `model`, `api`, `lib`, and `config`.
- Dependencies flow only from higher layers to lower layers.
- Slices on the same layer do not import each other's internals.
- A slice exposes a deliberate public API; consumers must not reach into its internal files.
- Keep framework routing files as thin composition/adaptation boundaries. Business logic belongs in FSD slices, not in route files.

The generated FSD profile should include import aliases and automated boundary checks. Prefer the official Feature-Sliced ESLint configuration where it fits the framework's ESLint setup; otherwise use a tested boundaries-based ESLint configuration. Do not rely on naming conventions or code review alone to enforce layer direction.

### Framework adapters

FSD is a shared architectural model, not one identical directory layout copied blindly into every framework.

**Next.js App Router**
- Keep Next.js route conventions in its framework-owned `app/` directory.
- Keep the FSD application architecture in a separate source tree. For this Next.js adapter, place the layers under `src/architecture/fsd/` (for example, `pages/`, `features/`, `entities/`, and `shared/`).
- Do not use `src/pages/`: Next.js reserves that path for the Pages Router, and it conflicts with the FSD `pages` layer.
- Route entries, layouts, loading/error boundaries, and route handlers should be thin adapters that compose or delegate to the appropriate FSD public APIs.
- Keep the Next.js App Router in the root `app/` directory. Its framework-owned routing tree is separate from the FSD `app` layer.

**SvelteKit**
- Retain SvelteKit's standard `src/routes` and `src/lib` conventions. Do not repurpose its route tree or pretend its `+page.svelte` files are interchangeable with React page modules.
- Place application modules under `src/lib/architecture/<architecture>/`. In FSD mode, the `pages` layer contains reusable Svelte page components, while `src/routes/+page.svelte` and other `+` files remain thin framework adapters.
- Use Svelte 5 components and snippets, `svelte-check` for component-aware diagnostics, and SvelteKit's generated route types.
- Use the Node adapter for the default Node.js deployment profile; other adapters can be optional integrations.
- Preserve SvelteKit's server/client module boundaries and test `+server` routes separately from client components.

**Nuxt 4**
- Keep Nuxt's framework-owned `app/pages`, `app/app.vue`, and root `server/` conventions.
- Place FSD modules in `app/architecture/fsd`, separate from `app/pages`; page components are thin adapters that compose FSD public APIs.
- Keep Nitro server routes and server-only modules out of the Vue application layer. Nuxt auto-imports must not bypass FSD public APIs.
- Use Nuxt's generated TypeScript configuration and `nuxt typecheck` with the supported TypeScript/Vue checker versions.

**Astro**
- Keep filesystem routes in `src/pages` and put FSD layers in the separate `src/architecture/fsd` tree.
- Use thin `.astro` route adapters and components; Astro frontmatter is server-side by default. Client interactivity belongs in explicit framework islands.
- The initial profile uses the official Node adapter so SSR and API routes work in the generated application. Static-only output can be an optional later deployment choice.

**Vite + React**
- Keep the client entry in `src/main.tsx` and `src/App.tsx`; the app component is a thin composition boundary.
- Use the conventional FSD tree under `src/architecture/fsd` with TypeScript path aliases and tested layer boundaries.
- This profile is a client-rendered SPA; do not imply that it includes a server runtime. Full-stack APIs require a separate backend or an optional server integration.

**TanStack Start**
- Keep file-based route entries in `src/routes` and router configuration in `src/router.tsx`.
- Put FSD layers under `src/architecture/fsd`; route files should compose page public APIs and keep server handlers separate from client UI.
- Use the Start Vite plugin to generate the route tree, and Nitro's Node preset/output for the default production server.
- Preserve Start's server/client import protection and use server functions for app-internal server logic or server routes for public HTTP endpoints.

### FSD generated example

A representative application tree (framework route files omitted) is:

```text
src/
├── app/
│   ├── providers/
│   ├── styles/
│   └── config/
├── pages/
│   └── dashboard/
│       ├── ui/
│       └── index.ts
├── widgets/
│   └── app-sidebar/
│       ├── ui/
│       └── index.ts
├── features/
│   └── update-profile/
│       ├── api/
│       ├── model/
│       ├── ui/
│       └── index.ts
├── entities/
│   └── user/
│       ├── api/
│       ├── model/
│       ├── ui/
│       └── index.ts
└── shared/
    ├── api/
    ├── config/
    ├── lib/
    └── ui/
```

This is a conceptual tree, not a requirement to create every layer or segment in every application. Empty layers should not be generated just to satisfy a diagram.

### Architecture validation

For FSD profiles, CI must additionally verify:

- No imports from a higher layer into a lower layer.
- No cross-slice imports on the same layer, except explicitly supported and documented cross-import mechanisms.
- No deep imports into another slice's internals.
- Public API entry points resolve correctly for TypeScript, the bundler, and the framework.
- Route entry files remain thin and do not bypass the architecture.
- Client-only modules do not leak into server-only execution paths, and server-only modules are not imported into client bundles.

At least one representative feature flow should be included in each FSD framework smoke test so the checks validate real composition rather than only empty directories.
