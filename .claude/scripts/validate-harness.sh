#!/usr/bin/env bash
# Рекурсивный валидатор AI-харнеса. Exit 1 при любом провале (для CI / make validate-ai).
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

fails=0
check() { # $1=описание, $2=код (0=ok)
  if [ "$2" -eq 0 ]; then printf 'PASS  %s\n' "$1"; else printf 'FAIL  %s\n' "$1"; fails=$((fails+1)); fi
}

[ -f "${REPO_ROOT}/CLAUDE.md" ]; check "CLAUDE.md существует" $?

bash "${SCRIPTS_DIR}/lint-tables.sh" >/dev/null 2>&1; check "нет таблиц в AI-файлах" $?

idx="${CLAUDE_DIR}/rules/_index.md"
[ -f "$idx" ]; check "rules/_index.md существует" $?

if [ -f "$idx" ]; then
  for r in "${CLAUDE_DIR}"/rules/*.md; do
    [ -e "$r" ] || continue
    b="$(basename "$r")"
    [ "$b" = "_index.md" ] && continue
    grep -q "$b" "$idx"; check "правило $b упомянуто в _index" $?
  done
fi

refs="$(grep -rhoE '\.claude/scripts/[A-Za-z0-9_-]+\.sh' "${REPO_ROOT}/CLAUDE.md" "${CLAUDE_DIR}/rules" 2>/dev/null | LC_ALL=C sort -u || true)"
while IFS= read -r s; do
  [ -n "$s" ] || continue
  [ -f "${REPO_ROOT}/${s}" ]; check "скрипт $s существует" $?
done <<EOF
$refs
EOF

bash "${SCRIPTS_DIR}/check-links.sh" "${REPO_ROOT}/CLAUDE.md" "${CLAUDE_DIR}" "${REPO_ROOT}/CONTRIBUTING.md" "${REPO_ROOT}/templates" >/dev/null 2>&1; check "нет битых ссылок (харнес + CONTRIBUTING)" $?

echo ""
if [ "$fails" -eq 0 ]; then
  log "validate-ai: всё зелёное"
  exit 0
else
  err "validate-ai: провалов — $fails"
  exit 1
fi
