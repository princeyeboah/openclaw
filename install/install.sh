#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

say() {
  echo "[Prince Installer] $*"
}

say "Starting Prince bootstrap (macOS-first)."

if [[ "$(uname -s)" != "Darwin" ]]; then
  say "Warning: this installer is optimized for macOS; continuing anyway."
fi

if command -v brew >/dev/null 2>&1; then
  say "Homebrew already installed."
else
  say "Homebrew not found. Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
  say "Homebrew installation complete."
fi

if command -v ollama >/dev/null 2>&1; then
  say "Ollama already installed."
else
  say "Ollama not found. Installing with Homebrew..."
  brew install ollama
  say "Ollama installation complete."
fi

say "Installing repository dependencies with pnpm..."
cd "$REPO_ROOT"
pnpm install
say "Dependency installation complete."

say "Done. No OpenClaw services were started automatically."
