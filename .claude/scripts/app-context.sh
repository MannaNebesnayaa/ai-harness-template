#!/usr/bin/env bash
# Доступ к коду приложения через уже собранный ast-index в клоне.
# Путь к клону — в переменной окружения CODE_REPO.
# Использование: app-context.sh <ast-index-подкоманда> [аргументы]
#   Примеры: symbol <Класс> | usages <Символ> | outline <файл> | search "<текст>"
# Для свежих MR/issue/CI используйте GitLab MCP (инструменты mcp__gitlab__*, см. .mcp.json).
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

repo="${CODE_REPO:-}"
if [ -z "$repo" ]; then
  cat >&2 <<'TXT'
app-context.sh — не задан путь к клону кодового репозитория.
Установите переменную окружения:
  export CODE_REPO=/путь/к/your-code-repo
Клон должен содержать уже собранный ast-index (index хранится в кэше ОС по пути репо).
Для свежих MR/issue/CI используйте GitLab MCP (mcp__gitlab__*).
TXT
  exit 2
fi
[ -d "$repo" ] || die "CODE_REPO указывает на несуществующий путь: $repo"
command -v ast-index >/dev/null 2>&1 || die "ast-index не найден в PATH. Установите его или используйте GitLab MCP."
[ "$#" -ge 1 ] || die "Использование: app-context.sh <ast-index-подкоманда> [аргументы]"
( cd "$repo" && ast-index "$@" )
