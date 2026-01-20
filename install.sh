#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_SRC="$ROOT/home"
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
  local os
  os="$(uname -s)"

  if [[ ! -d "$src_root" ]]; then
    return
  fi

  while IFS= read -r -d '' src; do
    rel="${src#$src_root/}"
    if [[ "$os" == "Darwin" && "$src_root" == "$CONFIG_SRC" && "$rel" == "ghostty/config" ]]; then
      continue
    fi
    dst="$dst_root/$rel"
    link_file "$src" "$dst"
  done < <(find "$src_root" -type f -print0)
}

link_tree "$HOME_SRC" "$HOME"
link_tree "$CONFIG_SRC" "$HOME/.config"

# Ghostty uses a macOS-specific config path.
ghostty_src="$CONFIG_SRC/ghostty/config"
if [[ -f "$ghostty_src" && "$(uname -s)" == "Darwin" ]]; then
  link_file "$ghostty_src" "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
fi

if (( APPLY )); then
  echo "Done. Backups: $backup_dir"
else
  echo "Dry run only. Re-run with --apply to make changes."
fi
