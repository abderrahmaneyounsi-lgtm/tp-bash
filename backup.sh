#!/bin/bash
set -Eeuo pipefail
DOSSIER="${1:-}"
DEST="${2:-$HOME/backups}"
if [ -z "$DOSSIER" ] || [ ! -d "$DOSSIER" ]; then
  echo "Erreur : dossier introuvable" >&2
  exit 1
fi
mkdir -p "$DEST"
HORO=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="$DEST/backup_${HORO}.tar.gz"
echo "[$HORO] Sauvegarde de $DOSSIER vers $ARCHIVE"
tar -czf "$ARCHIVE" "$DOSSIER"
echo "Sauvegarde OK"
for fichier in "$DEST"/backup_*.tar.gz; do
  [ -e "$fichier" ] || continue
  if [ -n "$(find "$fichier" -mtime +7)" ]; then
    rm "$fichier"
    echo "Supprime (plus de 7 jours) : $fichier"
  fi
done
