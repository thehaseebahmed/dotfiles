#!/bin/bash
set -euo pipefail
# Shared Linux installer; the homelab_ name keeps the homelab .chezmoiignore allowlist working.
IFS=$'\n\t'

if [[ "$(uname -s)" != "Linux" ]]; then
    echo "[INFO] neovim install skipped: this is not Linux."
    exit 0
fi

if command -v nvim >/dev/null 2>&1; then
    echo "[WARN] neovim already installed."
    exit 0
fi

if [ "$(id -u)" -ne 0 ]; then
    if ! command -v sudo >/dev/null 2>&1; then
        echo "[WARN] neovim install skipped: sudo is not available."
        exit 0
    fi
    SUDO="sudo"
else
    SUDO=""
fi

if command -v apt-get >/dev/null 2>&1; then
    echo "[INFO] Installing neovim with apt-get..."
    $SUDO apt-get update
    $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y neovim
elif command -v dnf >/dev/null 2>&1; then
    echo "[INFO] Installing neovim with dnf..."
    $SUDO dnf install -y neovim
elif command -v pacman >/dev/null 2>&1; then
    echo "[INFO] Installing neovim with pacman..."
    $SUDO pacman -Sy --needed --noconfirm neovim
else
    echo "[WARN] neovim install skipped: no supported package manager found."
    exit 0
fi

echo "[OK] neovim installed."
