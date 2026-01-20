#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$ROOT/.config"
BACKUP_ROOT="$HOME/.dotfiles-backup"

usage() {
  cat <<USAGE
Usage: ./install.sh [--apply]

Default is a dry run.
  --apply   Create backups and symlink files into place.
USAGE
}

APPLY=0
if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  usage
  exit 0
fi
if [[ "${1:-}" == "--apply" ]]; then
  APPLY=1
fi

backup_dir="$BACKUP_ROOT/$(date +%Y%m%d-%H%M%S)"

link_file() {
  local src="$1"
  local dst="$2"
  local rel
  rel="${dst#$HOME/}"

  if [[ -L "$dst" ]]; then
    local current
    current="$(readlink "$dst" || true)"
    if [[ "$current" == "$src" ]]; then
      echo "ok    $dst"
      return
    fi
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    local backup="$backup_dir/$rel"
    echo "backup $dst -> $backup"
    if (( APPLY )); then
      mkdir -p "$(dirname "$backup")"
      mv "$dst" "$backup"
    fi
  fi

  echo "link  $dst -> $src"
  if (( APPLY )); then
    mkdir -p "$(dirname "$dst")"
    ln -sfn "$src" "$dst"
  fi
}

export -f link_file

link_tree() {
  local src_root="$1"
  local dst_root="$2"

  if [[ ! -d "$src_root" ]]; then
    return
  fi

  while IFS= read -r -d '' src; do
    rel="${src#$src_root/}"
    dst="$dst_root/$rel"
    link_file "$src" "$dst"
  done < <(find "$src_root" -type f -print0)
}

link_tree "$CONFIG_SRC" "$HOME/.config"

# Link XDG-stored configs to legacy locations where needed.
if [[ -f "$CONFIG_SRC/zsh/.zshrc" ]]; then
  link_file "$CONFIG_SRC/zsh/.zshrc" "$HOME/.zshrc"
fi
if [[ -f "$CONFIG_SRC/zsh/.zprofile" ]]; then
  link_file "$CONFIG_SRC/zsh/.zprofile" "$HOME/.zprofile"
fi
if [[ -f "$CONFIG_SRC/zsh/.zshenv" ]]; then
  link_file "$CONFIG_SRC/zsh/.zshenv" "$HOME/.zshenv"
fi
if [[ -f "$CONFIG_SRC/git/config" ]]; then
  link_file "$CONFIG_SRC/git/config" "$HOME/.gitconfig"
fi
if [[ -f "$CONFIG_SRC/tmux/tmux.conf" ]]; then
  link_file "$CONFIG_SRC/tmux/tmux.conf" "$HOME/.tmux.conf"
fi
if [[ -f "$CONFIG_SRC/tmux/tmux.conf.local" ]]; then
  link_file "$CONFIG_SRC/tmux/tmux.conf.local" "$HOME/.tmux.conf.local"
fi

# macOS app-specific config paths.
if [[ "$(uname -s)" == "Darwin" ]]; then
  if [[ -f "$CONFIG_SRC/ghostty/config" ]]; then
    link_file "$CONFIG_SRC/ghostty/config" "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
  fi
  if [[ -f "$CONFIG_SRC/lazygit/config.yml" ]]; then
    link_file "$CONFIG_SRC/lazygit/config.yml" "$HOME/Library/Application Support/lazygit/config.yml"
  fi
fi

if (( APPLY )); then
  echo "Done. Backups: $backup_dir"
else
  echo "Dry run only. Re-run with --apply to make changes."
fi
