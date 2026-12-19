#!/usr/bin/env bash
set -euo pipefail

REPO_SLUG="3274375092/dotfiles"
REPO_URL="https://github.com/${REPO_SLUG}.git"
DEST="${HOME}/dotfiles"

if [ -f "$PWD/apply.sh" ] && [ -d "$PWD/home" ]; then
  REPO_DIR="$PWD"
else
  if [ -d "$DEST/.git" ]; then
    echo "==> 更新 $DEST"
    git -C "$DEST" pull --ff-only || true
  else
    if ! command -v git >/dev/null 2>&1; then
      sudo pacman -S --needed --noconfirm git
    fi
    echo "==> 克隆 dotfiles 到 $DEST"
    git clone "$REPO_URL" "$DEST"
  fi
  REPO_DIR="$DEST"
fi

cd "$REPO_DIR"
bash "$REPO_DIR/bootstrap.sh" "$@"
