#!/usr/bin/env bash
set -euo pipefail

T5="/run/media/ayato/Samsung_T5"
DEST="$T5/backup-home/"
ERRLOG="$HOME/rsync-errors.log"

if ! mountpoint -q "$T5"; then
  echo "❌ Le SSD n'est pas monté ($T5)" >&2
  exit 1
fi

echo "🏠 Sauvegarde du home..."

rc=0
rsync -a --no-links -h --info=progress2,nonreg0 \
  --exclude='.venv/***' \
  --exclude='*venv/' \
  --exclude='__pycache__/***' \
  --exclude='.config/discord/***' \
  --exclude='.config/spotify/***' \
  --exclude='.config/dconf/***' \
  --exclude='.config/pulse/***' \
  --exclude='.config/nautilus/***' \
  --exclude='.config/yay/***' \
  --exclude='.config/zen/***' \
  --include='autodidactie/***' \
  --include='dev/' \
  --include='dev/logiops/***' \
  --include='Documents/***' \
  --include='Downloads/***' \
  --include='Pictures/***' \
  --include='Projects/***' \
  --include='Videos/***' \
  --include='vault/***' \
  --include='dotfiles/***' \
  --include='.config/***' \
  --include='.claude/***' \
  --include='.ssh/***' \
  --include='.zshrc' \
  --include='.zshenv' \
  --include='.bashrc' \
  --include='.bash_profile' \
  --include='.gitconfig' \
  --include='.vimrc' \
  --include='.tmux.conf' \
  --exclude='*' \
  --delete \
  --backup --backup-dir="$T5/backup-suppressed/$(date +%F_%H%M)" \
  "$HOME/" \
  "$DEST" \
  2> "$ERRLOG" || rc=$?

if [[ $rc -eq 0 ]]; then
  echo "✅ Home sauvegardé dans $DEST"
else
  echo "⚠️  rsync a terminé avec le code $rc, voir $ERRLOG" >&2
  exit "$rc"
fi
