# hub

[![License: MIT](https://img.shields.io/github/license/donniean/hub)](https://github.com/donniean/hub/blob/main/LICENSE) [![CI](https://github.com/donniean/hub/actions/workflows/ci.yaml/badge.svg)](https://github.com/donniean/hub/actions/workflows/ci.yaml)

A public collection repository for personal use. It stores public material that belongs in version control but does not warrant a standalone repository. The scope is intentionally broad; the current directories describe how the repository is organized today, not fixed long-term categories, and other public material can be added over time.

## Contents

- [`.github/workflows/`](.github/workflows/): GitHub Actions workflows for CI, dependency updates, and pull request automation; some workflows are reusable workflows used by other personal repositories.
- [`apps/`](apps/): Small apps, experiments, and pages that can be viewed independently.
- [`scripts/`](scripts/): Day-to-day maintenance scripts, with system, environment, application, and repository diagnostics under [`inspect/`](scripts/inspect/) and local toolchain and repository updates under [`update/`](scripts/update/).
- [`snippets/`](snippets/): Reusable code and reference snippets for study, practice, interviews, and utilities.

Review the script before running anything under `scripts/`. Update scripts may modify the local toolchain, switch branches in other local repositories, install dependencies, or delete local data.

[`repos.sh`](scripts/update/repos.sh) and [`pnpm-refresh.sh`](scripts/update/pnpm-refresh.sh) expect the repositories listed in each script under `~/repos`. [`npm-global.sh`](scripts/update/npm-global.sh) also uses this directory as its working directory.

Output from inspection scripts may include local environment details, account state, config paths, or other information that is not suitable for public sharing. Review and redact it before external reuse.

## Requirements

- The Node.js version is defined by [`.nvmrc`](.nvmrc) and `engines.node` in [`package.json`](package.json). See [Node.js version upgrade](docs/node-version-upgrade.md).
- The required pnpm version is pinned by the `packageManager` in [`package.json`](package.json).

## Commands

```bash
pnpm install
pnpm run lint:markdown
pnpm run format:oxfmt:check
pnpm run lint:spellcheck
pnpm run lint:autocorrect
pnpm run test
pnpm run test:unit
pnpm run test:unit:coverage
pnpm run test:unit:watch
pnpm run test:unit:ui
pnpm run serve
```

`pnpm run lint` includes `lint:knip` and `lint:oxlint`. `lint:oxlint` is not part of the current default validation for legacy snippets; the long-term target is to fix those snippets or migrate them to TypeScript so they meet the JavaScript linting standard.

`pnpm run serve` starts a static server for [`apps/playground/`](apps/playground/).

## License

[MIT](LICENSE)
