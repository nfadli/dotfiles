#!/usr/bin/env bash
set -e

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CFG="$HOME/.config"
TARGETS=(
  "fish"
  "gitconfig"
  "tmux.conf"
  "nvim"
  "alacritty"
  "hypr"
)

if [ "$1" = "reset" ]; then
  echo "Resetting dotfiles..."
  for name in "${TARGETS[@]}"; do
    item="$SRC/$name"
    [ -e "$item" ] || continue
    if [ -d "$item" ]; then
      rm -rf "$CFG/$name"
      echo " -> [FOLDER] Reset $name"
    elif [ -f "$item" ]; then
      rm -f "$HOME/.$name"
      echo " -> [FILE] Reset $name"
    fi
  done
  echo "Reset complete."
  exit 0
fi

echo "Deploying dotfiles..."
mkdir -p "$CFG"
HAS_RSYNC=0
command -v rsync >/dev/null 2>&1 && HAS_RSYNC=1

for name in "${TARGETS[@]}"; do
  item="$SRC/$name"
  if [ ! -e "$item" ]; then
    echo "Warning: Target '$name' Not found in $SRC, Skipped."
    continue
  fi

  if [ -d "$item" ]; then
    target="$CFG/$name"
    mkdir -p "$target"
    if [ "$HAS_RSYNC" -eq 1 ]; then
      if [ "$name" = "nvim" ]; then
        rsync -a --delete-after --exclude='*lock.json' "$item/" "$target/"
      else
        rsync -a --delete-after "$item/" "$target/"
      fi
    else
      cp -rf "$item"/. "$target/"
    fi
    echo " -> [FOLDER] $name"
  elif [ -f "$item" ]; then
    tmp="$(mktemp "$HOME/.${name}.XXXXXX")"
    if cp -f "$item" "$tmp"; then
      mv -f "$tmp" "$HOME/.$name"
    else
      rm -f "$tmp"
      exit 1
    fi
    echo " -> [FILE] $name"
  fi
done

echo "Done."
