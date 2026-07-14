#!/usr/bin/env bash
# Сборка .claude/feature-index.md из specs/ и tz/ (детерминированно, без таблиц).
# Режим поиска: docs-index.sh --search "<term>"  (ripgrep если есть, иначе grep).
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

if [ "${1:-}" = "--search" ]; then
  shift
  term="${*:-}"; [ -n "$term" ] || die "Использование: docs-index.sh --search <term>"
  roots="${REPO_ROOT}/specs ${REPO_ROOT}/tz ${REPO_ROOT}/context ${REPO_ROOT}/changelog"
  if [ "$(search_tool)" = "rg" ]; then
    rg -n --no-heading "$term" $roots 2>/dev/null || true
  else
    grep -rnE "$term" $roots 2>/dev/null || true
  fi
  exit 0
fi

out="${CLAUDE_DIR}/feature-index.md"
tmp="$(mktemp)"; trap 'rm -f "$tmp"' EXIT

{
  echo "# Индекс фич (feature-index)"
  echo ""
  echo "> Авто-генерация: \`make feature-index\`. Не редактировать вручную. Источник — specs/ и tz/."
  echo ""
} > "$tmp"

files="$(find "${REPO_ROOT}/specs" "${REPO_ROOT}/tz" -type f -name '*.md' 2>/dev/null | LC_ALL=C sort)"

while IFS= read -r f; do
  [ -n "$f" ] || continue
  rel="${f#$REPO_ROOT/}"
  title="$(grep -m1 '^# ' "$f" 2>/dev/null | sed 's/^# //')"
  [ -n "$title" ] || title="$(basename "$f" .md)"
  if grep -qE 'PLACEHOLDER|TBD|⚠️' "$f" 2>/dev/null; then
    status="⚠️ есть placeholder"
  elif printf '%s' "$rel" | grep -q '^specs/'; then
    status="spec (актуальное)"
  else
    status="tz (источник)"
  fi
  date="$(git -C "$REPO_ROOT" log -1 --format=%cs -- "$f" 2>/dev/null || true)"
  [ -n "$date" ] || date="—"
  eps="$(grep -hoE '(GET|POST|PATCH|PUT|DELETE) +/[A-Za-z0-9_/{}.-]+|app/v[0-9][A-Za-z0-9_/{}.-]*' "$f" 2>/dev/null | LC_ALL=C sort -u || true)"
  links="$(grep -hoE 'https?://[^ )>]+' "$f" 2>/dev/null | grep -iE 'figma|confluence|miro|bitrix' | LC_ALL=C sort -u || true)"

  {
    echo "## ${title}"
    echo ""
    echo "- **Файл:** [${rel}](../${rel// /%20})"
    echo "- **Тип:** ${status}"
    echo "- **Обновлён:** ${date}"
    if [ -n "$eps" ]; then
      echo "- **API:**"
      printf '%s\n' "$eps" | sed 's/^/    - /'
    fi
    if [ -n "$links" ]; then
      echo "- **Ссылки:**"
      printf '%s\n' "$links" | sed 's/^/    - /'
    fi
    echo ""
  } >> "$tmp"
done <<EOF
$files
EOF

mv "$tmp" "$out"
trap - EXIT
log "Готово: ${out#$REPO_ROOT/}"
