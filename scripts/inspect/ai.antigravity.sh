#!/usr/bin/env bash

set -uo pipefail

export PS4=$'\n+CMD [\D{%Y-%m-%dT%H:%M:%S%z}] [${BASH_SOURCE##*/}:${LINENO}] '

set -x

brew info --cask antigravity
brew info --cask antigravity-cli

type -a agy

agy --version

agy --project hub models
agy --project hub agents
agy plugin list --json
agy mcp list

bat --paging=never --style=full \
  ~/.gemini/antigravity-cli/settings.json \
  ~/.gemini/config/config.json \
  ~/.gemini/config/mcp_config.json \
  ~/.gemini/AGENTS.md

eza --oneline --all --group-directories-first --git-ignore ~/.gemini/config/skills/
