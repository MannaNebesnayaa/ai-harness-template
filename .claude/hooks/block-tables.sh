#!/usr/bin/env bash
# PostToolUse(Write|Edit): если в AI-файле появилась Markdown-таблица — вернуть замечание (exit 2).
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

input="$(cat)"
fp="$(hook_file_path "$input")"
[ -n "$fp" ] || exit 0
is_ai_file "$fp" || exit 0

if grep -qE '^[[:space:]]*\|.*\|' "$fp" 2>/dev/null; then
  echo "block-tables: в AI-файле '${fp}' обнаружена Markdown-таблица. Замените на списки или формат '**Ключ:** значение' (см. .claude/rules/formatting.md)." >&2
  exit 2
fi
exit 0
