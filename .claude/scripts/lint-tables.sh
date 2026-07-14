#!/usr/bin/env bash
# Запрет Markdown-таблиц в AI-файлах (CLAUDE.md, .claude/rules, .claude/references, templates).
# Человеческие specs/ и tz/ не проверяются. Exit 1 при нахождении таблицы.
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

found=0
while IFS= read -r f; do
  [ -n "$f" ] || continue
  hits="$(table_rows_in "$f")"
  if [ -n "$hits" ]; then
    found=1
    warn "Таблица в AI-файле: ${f#$REPO_ROOT/}"
    printf '%s\n' "$hits" | sed 's/^/    /' >&2
  fi
done <<EOF
$(ai_md_files)
EOF

if [ "$found" -ne 0 ]; then
  err "Найдены Markdown-таблицы в AI-файлах. Используйте формат '**Ключ:** значение' или списки."
  exit 1
fi
log "OK: таблиц в AI-файлах не найдено."
