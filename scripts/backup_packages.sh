#!/usr/bin/env bash
set -euo pipefail

T5="/run/media/ayato/Samsung_T5"
DEST="$T5/back-up-packages"

if ! mountpoint -q "$T5"; then
  echo "❌ Le SSD n'est pas monté ($T5)" >&2
  exit 1
fi

mkdir -p "$DEST"

echo "📦 Sauvegarde des listes de paquets..."
pacman -Qqe  > "$DEST/pkglist_all.txt"
pacman -Qqen > "$DEST/pkglist_native.txt"
pacman -Qqem > "$DEST/pkglist_aur.txt" || true   # renvoie 1 s'il n'y a aucun paquet AUR

echo "⚙️  Sauvegarde des services activés..."
systemctl list-unit-files --state=enabled --no-legend > "$DEST/services_system_enabled.txt"
systemctl --user list-unit-files --state=enabled --no-legend > "$DEST/services_user_enabled.txt"

echo "✅ Paquets et services sauvegardés dans $DEST"
