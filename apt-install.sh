#!/bin/bash
set -euo pipefail

[[ $EUID -ne 0 ]] && echo "Run with sudo" >&2 && exit 1

apt update && apt upgrade -y

apt install -y unattended-upgrades && dpkg-reconfigure -plow unattended-upgrades 

apt install -y \
  curl \
  git \
  linux-headers-$(uname -r) \
  neovim \
  ripgrep \
  tmux \
  tree \
  vim

# Install rust
curl --proto '=https' --tlsv1.2 https://sh.rustup.rs -sSf | sh
rustup component add rust-analyzer
