#!/usr/bin/env bash
# Проверка относительных Markdown-ссылок. Exit 1 при битых.
# Использование: check-links.sh [пути...]   (по умолчанию — все .md репозитория)
#   Пропускаются http(s)/mailto/якоря и ссылки с query-строкой (?...), напр. GitHub issues.
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

tmp="$(mktemp)"; trap 'rm -f "$tmp"' EXIT

list_files() {
  if [ "$#" -gt 0 ]; then
    local p
    for p in "$@"; do
      if [ -d "$p" ]; then
        find "$p" -type f -name '*.md' -not -path '*/.git/*'
      elif [ -f "$p" ]; then
        printf '%s\n' "$p"
      fi
    done
  else
    find "$REPO_ROOT" -type f -name '*.md' -not -path '*/.git/*'
  fi
}

list_files "$@" | LC_ALL=C sort | while IFS= read -r f; do
  [ -n "$f" ] || continue
  d="$(dirname "$f")"
  grep -oE '\]\([^)]+\)' "$f" 2>/dev/null | sed -E 's/^\]\(//; s/\)$//' | while IFS= read -r target; do
    [ -n "$target" ] || continue
    case "$target" in
      http://*|https://*|mailto:*|\#*) continue ;;
      *\?*) continue ;;
    esac
    path="${target%%#*}"
    [ -n "$path" ] || continue
    path="$(printf '%s' "$path" | sed 's/%20/ /g')"
    case "$path" in
      /*) abs="$path" ;;
      *)  abs="${d}/${path}" ;;
    esac
    [ -e "$abs" ] || printf 'BROKEN: %s -> %s\n' "${f#$REPO_ROOT/}" "$target" >> "$tmp"
  done
done

if [ -s "$tmp" ]; then
  cat "$tmp" >&2
  err "Битых ссылок: $(wc -l < "$tmp" | tr -d ' ')"
  exit 1
fi
log "OK: битых относительных ссылок не найдено."
