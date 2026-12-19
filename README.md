# nn 的 CachyOS / Niri / Noctalia dotfiles

当前桌面环境：CachyOS + niri 26.04 + Noctalia 5.x + Feathers and Flame。

## 包含内容

- `home/.config/niri/` — niri 配置（含自定义键位、规则、热规则）
- `home/.config/noctalia/` — Noctalia 配置、调色板和模板
- `home/.local/state/noctalia/settings.toml` — Noctalia v5 运行时用户配置（含模糊、锁屏、壁纸目录等）
- `home/.config/alacritty/` — Alacritty 终端
- `home/.config/fish/` — fish shell
- `home/.config/nvim/` — Neovim / LazyVim 配置
- `home/.config/btop/` — btop 配置与主题
- `home/.config/fcitx5/` — Fcitx5 输入法
- `home/图片/壁纸/` — 壁纸图片（12 张）
- `home/.local/share/feathers-and-flame/config-ref/deployed/niri/cfg/keybinds.kdl` — 自定义过的系统键位文件
- `home/.local/share/feathers-and-flame/config-ref/deployed/niri/cfg/rules.kdl` — 已开启 Noctalia 模糊的规则文件

## 未包含

- 浏览器、VPN、代理、聊天软件、密码管理器等可能含隐私/凭据的配置
- Feathers and Flame 本体（由 CachyOS/FAF 安装提供）

## 依赖

建议先安装：

```bash
sudo pacman -S cachyos-niri-noctalia
```

并安装 Feathers and Flame（https://github.com/SerrpentDagger/feathers-and-flame）。
本仓库中的 `keybinds.kdl` / `rules.kdl` 会覆盖 Feathers and Flame 的 deployed 配置。

## 恢复

```bash
git clone <本仓库地址> ~/dotfiles
cd ~/dotfiles
./install.sh
```

脚本会把现有文件备份到 `~/.dotfiles-backup-时间戳`，再复制仓库中的文件到 `$HOME`。

恢复后可选设置壁纸目录软链接：

```bash
ln -sfn "$HOME/图片/壁纸" "$HOME/.local/share/feathers-and-flame/wallpaper"
```

然后重启 niri/Noctalia，或重新登录。
