#!/bin/bash
set -Eeuo pipefail
LOG="ci.log"
REP="workspace"
URL="${1:-}"
log() { echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" | tee -a "$LOG"; }
if [ -z "$URL" ]; then
  echo "Usage : $0 <url_depot>" >&2
  exit 1
fi
if [ -d "$REP/.git" ]; then
  log "Mise a jour du depot"
  git -C "$REP" pull
else
  log "Clonage du depot"
  git clone "$URL" "$REP"
fi
run_tests() {
  log "Test 1 : le depot n'est pas vide"
  [ -n "$(ls -A "$REP")" ]
  log "Test 2 : syntaxe des scripts .sh"
  for f in "$REP"/*.sh; do
    [ -e "$f" ] || continue
    bash -n "$f"
  done
}
if run_tests; then
  log "SUCCES : tous les tests passent"
  exit 0
else
  log "ECHEC : un test a echoue"
  exit 1
fi
