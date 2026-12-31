#!/usr/bin/env bash
# Shared logic for syncing data/json-data with the EasyStore share.
# Usage: json_sync.sh push|pull
#   APPLY=1  write (default is preview)
#   FORCE=1  source wins where files differ; needed for the first push (2014 laptop only)
#   SUBDIR=  limit to one folder, e.g. resources/materials
# Never deletes. Replaced files are backed up first.
set -euo pipefail

MODE="${1:?usage: json_sync.sh push|pull}"
REPO="$(cd "$(dirname "$0")/.." && pwd)"
LOCAL="${LOCAL:-$REPO/data/json-data}"
SHARE="${SHARE:-/Volumes/easystore/galaxy_game_sync/json-data}"
MANIFEST="${MANIFEST:-$HOME/.galaxy_json_sync_manifest}"
STAMP="$(date +%Y%m%d-%H%M%S)-$(hostname -s)"

# Mount the Pi share if needed, and never treat a local folder under /Volumes as the share
if [[ "$SHARE" == /Volumes/easystore/* ]]; then
  mounted() { mount | grep -i 'raspberrypi.*/easystore on /Volumes/easystore (smbfs' >/dev/null; }
  if ! mounted; then
    open "${SHARE_URL:-smb://RASPBERRYPI.local/easystore}" || true
    for _ in $(seq 1 30); do mounted && break; sleep 1; done
  fi
  mounted || { echo "ERROR: Pi share is not mounted at /Volumes/easystore" >&2; exit 1; }
fi

[[ -d "$LOCAL" ]] || { echo "ERROR: local folder not found: $LOCAL" >&2; exit 1; }
[[ -d "$SHARE" ]] || { echo "ERROR: share not mounted or missing: $SHARE" >&2; exit 1; }

case "$MODE" in
  push) SRC="$LOCAL"; DST="$SHARE"; BACKUP="$(dirname "$SHARE")/_backups/$STAMP" ;;
  pull) SRC="$SHARE"; DST="$LOCAL"; BACKUP="$HOME/galaxy-json-backup/$STAMP" ;;
  *) echo "usage: json_sync.sh push|pull" >&2; exit 1 ;;
esac

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

hashes() {
  [[ -d "$1/${SUBDIR:-.}" ]] || return 0
  (cd "$1" && find "./${SUBDIR:-.}" -type f ! -name '.DS_Store' ! -name '._*' -exec shasum {} +) |
    awk '{h=$1; p=substr($0, length($1)+3); sub(/^\.\/(\.\/)?/, "", p); print h "\t" p}'
}

hashes "$SRC" > "$TMP/src"
hashes "$DST" > "$TMP/dst"
had=1
[[ -f "$MANIFEST" ]] || { had=0; : > "$MANIFEST"; }

awk -F'\t' -v mode="$MODE" -v force="${FORCE:-0}" -v had="$had" '
  f=="base" {b[$2]=$1; next}
  f=="src"  {s[$2]=$1; all[$2]=1; next}
  f=="dst"  {d[$2]=$1; all[$2]=1}
  END {
    for (p in all) {
      if ((p in s) && (p in d) && s[p]==d[p]) a="SAME"
      else if (!(p in s)) a="DEST_ONLY"
      else if (!(p in d)) {
        if (force!=1 && (b[p]==s[p] || (mode=="push" && had==0))) a="HELD"
        else a="NEW"
      }
      else if (force==1 || b[p]==d[p]) a="REPLACE"
      else if (b[p]==s[p]) a="DEST_NEWER"
      else a="CONFLICT"
      h = (p in s) ? s[p] : d[p]
      print a "\t" h "\t" p
    }
  }' f=base "$MANIFEST" f=src "$TMP/src" f=dst "$TMP/dst" | sort -t "$(printf '\t')" -k1,1 -k3 > "$TMP/plan"

echo "$MODE: $SRC -> $DST"
awk -F'\t' '$1!="SAME" {print "  " $1 "  " $3} {n[$1]++} END {print ""; for (k in n) print k ": " n[k]}' "$TMP/plan"

if [[ "${APPLY:-0}" != "1" ]]; then
  echo "PREVIEW ONLY. Set APPLY=1 to write."
  [[ "$had" == "1" ]] || rm -f "$MANIFEST"
  exit 0
fi

: > "$TMP/seen"
while IFS=$'\t' read -r action hash path; do
  case "$action" in
    NEW|REPLACE)
      if [[ "$action" == "REPLACE" ]]; then
        mkdir -p "$BACKUP/$(dirname "$path")"
        cp -p "$DST/$path" "$BACKUP/$path"
      fi
      mkdir -p "$DST/$(dirname "$path")"
      cp "$SRC/$path" "$DST/$path"
      printf '%s\t%s\n' "$hash" "$path" >> "$TMP/seen" ;;
    SAME) printf '%s\t%s\n' "$hash" "$path" >> "$TMP/seen" ;;
    DEST_ONLY)
      # remember laptop-only files so a later push does not upload them
      if [[ "$MODE" == "pull" ]]; then printf '%s\t%s\n' "$hash" "$path" >> "$TMP/seen"; fi ;;
  esac
done < "$TMP/plan"

awk -F'\t' '{m[$2]=$1} END {for (p in m) print m[p] "\t" p}' "$MANIFEST" "$TMP/seen" > "$TMP/manifest"
cp "$TMP/manifest" "$MANIFEST"
echo "Done. Backups of replaced files (if any): $BACKUP"
