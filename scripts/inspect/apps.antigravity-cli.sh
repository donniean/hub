#!/usr/bin/env bash

set -uo pipefail

export PS4=$'\n+CMD [\D{%Y-%m-%dT%H:%M:%S%z}] [${BASH_SOURCE##*/}:${LINENO}] '

set -x

brew info antigravity-cli

type -a antigravity-cli

agy --version

agy agents
agy models
agy plugin list --json
agy mcp list --json

bat --paging=never --style=full \
  "$HOME/.gemini/config/config.json" \
  "$HOME/.gemini/config/mcp_config.json" \
  "$HOME/.gemini/config/AGENTS.md"

npx --yes skills@latest list --global
eza --oneline --all --group-directories-first --git-ignore "$HOME/.gemini/config/skills/"

npx --yes --package=@playwright/cli@latest playwright-cli --version
