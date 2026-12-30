#!/bin/bash

set -euo pipefail

DOTFILES_REPO="https://github.com/kazk1018/dotfiles.git"
DOTFILES_DIR="$HOME/dev/src/github.com/kazk1018/dotfiles"
MISE_CONFIG="$HOME/.config/mise/config.toml"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "This script supports macOS only." >&2
  exit 1
fi

# Homebrew（Command Line Tools も入るので git もここで使えるようになる）
if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# mise
if ! command -v mise >/dev/null 2>&1; then
  brew install mise
fi

# dotfiles
if [ ! -d "$DOTFILES_DIR/.git" ]; then
  mkdir -p "$(dirname "$DOTFILES_DIR")"
  git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
fi

# グローバルの mise 設定をリポジトリにリンク（既存のファイルは退避）
src="$DOTFILES_DIR/mise/.config/mise/config.toml"
if [ "$(readlink "$MISE_CONFIG" 2>/dev/null)" != "$src" ]; then
  mkdir -p "$(dirname "$MISE_CONFIG")"
  if [ -e "$MISE_CONFIG" ] || [ -L "$MISE_CONFIG" ]; then
    mv "$MISE_CONFIG" "$MISE_CONFIG.bak.$(date +%Y%m%d%H%M%S)"
  fi
  ln -s "$src" "$MISE_CONFIG"
fi

mise bootstrap
