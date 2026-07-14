#!/usr/bin/env bash
# Общая библиотека хуков проекта. Bash 3.2+, без внешних зависимостей (без jq).

# Извлечь file_path из JSON-события хука. $1 — прочитанный stdin.
hook_file_path() {
  printf '%s' "$1" | grep -oE '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed -E 's/.*:[[:space:]]*"//; s/"$//'
}

# Является ли путь AI-файлом (где таблицы запрещены)?
is_ai_file() {
  case "$1" in
    *.md) ;;
    *) return 1 ;;
  esac
  case "$1" in
    */CLAUDE.md|CLAUDE.md) return 0 ;;
    */.claude/rules/*|*/.claude/references/*|*/templates/*) return 0 ;;
  esac
  return 1
}
