# Contributing

## Local setup

```bash
mise install
bun install
bun run dev
```

## Checks

```bash
task check
task format
```

## Git hooks

Initialize Git first, then install the hooks:

```bash
git init
task hooks:install
```

The commit-msg hook validates **Gitmoji + Conventional Commits**:

```text
✨ feat: add account settings
🐛 fix(api): handle expired sessions
📝 docs: explain local setup
```

## Changelog

```bash
task changelog
```
