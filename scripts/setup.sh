#!/bin/sh
set -eu

repo_dir=$(cd "$(dirname "$0")/.." && pwd)
mise_bin="$HOME/.local/bin/mise"

if ! command -v mise >/dev/null 2>&1 && [ ! -x "$mise_bin" ]; then
  curl -fsSL https://mise.run | sh
fi

mise_bin=$(command -v mise || echo "$mise_bin")

"$mise_bin" -C "$repo_dir" bootstrap "$@"

echo "Setup finished. Log out and back in to start Zsh as your login shell."
