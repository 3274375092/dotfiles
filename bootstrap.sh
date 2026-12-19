#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if [ ! -d "$HOME/.local/share/feathers-and-flame" ]; then
  cat <<'EOF'
还没有发现 Feathers and Flame。

请先在 CachyOS（桌面选择 Niri）上运行：
  curl -fsSL https://raw.githubusercontent.com/3274375092/feathers-and-flame/master-v2/clone.sh | bash

安装并重启后，再重新运行本脚本。
EOF
  exit 1
fi

if command -v pacman >/dev/null 2>&1; then
  sudo pacman -S --needed --noconfirm \
    alacritty fish btop fcitx5 fcitx5-configtool fcitx5-gtk fcitx5-qt fcitx5-rime \
    fish-autopair fish-pure-prompt fisher gimp freetube nethogs nvtop github-cli \
    nautilus-open-any-terminal
fi

"$REPO_DIR/apply.sh"

if command -v gsettings >/dev/null 2>&1; then
  gsettings set com.github.stunkymonkey.nautilus-open-any-terminal terminal alacritty || true
fi

# 把 Feathers 的壁纸目录合并到统一目录，并改成软链接。
FAF_WP="$HOME/.local/share/feathers-and-flame/wallpaper"
WP="$HOME/图片/壁纸"
if [ -d "$FAF_WP" ] && [ ! -L "$FAF_WP" ]; then
  mkdir -p "$WP"
  find "$FAF_WP" -maxdepth 1 -type f -exec cp -n {} "$WP/" \;
  BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$BACKUP"
  mv "$FAF_WP" "$BACKUP/wallpaper"
  ln -s "$WP" "$FAF_WP"
fi

echo "完成，请重启 niri 或重新登录。"
