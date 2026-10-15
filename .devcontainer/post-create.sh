#!/usr/bin/env bash
set -euo pipefail

mise trust
mise install
mise run setup

activation='eval "$(mise activate bash)"'
if ! grep -Fxq "$activation" "$HOME/.bashrc"; then
  printf '\n%s\n' "$activation" >> "$HOME/.bashrc"
fi
