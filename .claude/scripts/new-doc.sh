#!/usr/bin/env bash
# Скаффолд нового документа из шаблона templates/<type>.md.
# Использование: new-doc.sh <tz|spec|meeting|note> "<название>"
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

type="${1:-}"; name="${2:-}"
[ -n "$type" ] && [ -n "$name" ] || die "Использование: new-doc.sh <tz|spec|meeting|note> \"<название>\""

case "$type" in
  tz)      dest_dir="${REPO_ROOT}/tz";       fname="ТЗ ${name}.md" ;;
  spec)    dest_dir="${REPO_ROOT}/specs";    fname="${name}.md" ;;
  meeting) dest_dir="${REPO_ROOT}/meetings"; fname="${name} $(date +%d.%m).md" ;;
  note)    dest_dir="${REPO_ROOT}/notes";    fname="${name}.md" ;;
  *) die "Неизвестный тип: $type (ожидается tz|spec|meeting|note)" ;;
esac

tpl="${REPO_ROOT}/templates/${type}.md"
[ -f "$tpl" ] || die "Нет шаблона: ${tpl#$REPO_ROOT/}"
mkdir -p "$dest_dir"
dest="${dest_dir}/${fname}"
[ -e "$dest" ] && die "Файл уже существует: ${dest#$REPO_ROOT/}"

today="$(date +%Y-%m-%d)"
awk -v n="$name" -v d="$today" '{ gsub(/\{\{NAME\}\}/, n); gsub(/\{\{DATE\}\}/, d); print }' "$tpl" > "$dest"
log "Создан: ${dest#$REPO_ROOT/}"
printf '%s\n' "$dest"
