#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SRC="$REPO_DIR/home"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

echo "Installing dotfiles from $SRC"
echo "Existing files will be backed up to $BACKUP"

while IFS= read -r -d '' src; do
  rel="${src#$SRC/}"
  dst="$HOME/$rel"

  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$BACKUP/$(dirname "$rel")"
    cp -a "$dst" "$BACKUP/$rel"
  fi

  mkdir -p "$(dirname "$dst")"
  rm -f "$dst"
  cp -a "$src" "$dst"
done < <(find "$SRC" -type f -print0)

echo "Done. Backups: $BACKUP"
echo "Note: this repo only includes config files, not wallpapers or secrets."
