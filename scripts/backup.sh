#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"$SCRIPT_DIR/backup_packages.sh"
echo
"$SCRIPT_DIR/backup_home.sh"

echo
echo "🎉 Backup complet terminé"
