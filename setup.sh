#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[env_setup] 开始执行 setup.sh"

install_homebrew() {
  if command -v brew >/dev/null 2>&1; then
    echo "[env_setup] Homebrew 已安装"
  else
    echo "[env_setup] 正在安装 Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
}

install_packages() {
  echo "[env_setup] 安装常用命令行工具"
  brew update
  brew install git zsh tmux neovim git-lfs curl wget ripgrep fd
}

link_dotfiles() {
  echo "[env_setup] 创建配置文件软链接"
  mkdir -p "$HOME/.config"

  if [ -f "$ROOT_DIR/config/.gitconfig" ]; then
    ln -sf "$ROOT_DIR/config/.gitconfig" "$HOME/.gitconfig"
  fi

  if [ -f "$ROOT_DIR/config/.zshrc" ]; then
    ln -sf "$ROOT_DIR/config/.zshrc" "$HOME/.zshrc"
  fi

  if [ -f "$ROOT_DIR/config/nvim/init.vim" ]; then
    mkdir -p "$HOME/.config/nvim"
    ln -sf "$ROOT_DIR/config/nvim/init.vim" "$HOME/.config/nvim/init.vim"
  fi
}

main() {
  install_homebrew
  install_packages
  link_dotfiles
  echo "[env_setup] 设置完成。请根据需要手动检查并执行其他配置。"
}

main
