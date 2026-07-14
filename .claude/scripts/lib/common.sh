#!/usr/bin/env bash
# Общая библиотека скриптов AI-харнеса.
# Совместимо с bash 3.2 и BSD-утилитами (macOS). Намеренно НЕ включает `set -e`
# (скрипты сами выбирают режим; grep с пустым результатом не должен ронять всё).

# Корень репозитория (корректно работает и из git worktree).
REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
CLAUDE_DIR="${REPO_ROOT}/.claude"
SCRIPTS_DIR="${CLAUDE_DIR}/scripts"

log()  { printf '%s\n' "$*" >&2; }
warn() { printf 'WARN: %s\n' "$*" >&2; }
err()  { printf 'ERROR: %s\n' "$*" >&2; }
die()  { err "$*"; exit 1; }

# Инструмент поиска: реальный бинарь ripgrep, если есть; иначе grep.
search_tool() { if command -v rg >/dev/null 2>&1; then echo rg; else echo grep; fi; }

# Директории/файлы, где таблицы Markdown запрещены (AI-facing).
ai_targets() {
  printf '%s\n' \
    "${REPO_ROOT}/CLAUDE.md" \
    "${CLAUDE_DIR}/rules" \
    "${CLAUDE_DIR}/references" \
    "${REPO_ROOT}/templates"
}

# Все существующие .md внутри AI-targets.
ai_md_files() {
  local t
  ai_targets | while IFS= read -r t; do
    if [ -f "$t" ]; then
      printf '%s\n' "$t"
    elif [ -d "$t" ]; then
      find "$t" -type f -name '*.md' 2>/dev/null
    fi
  done | LC_ALL=C sort -u
}

# Строки-таблицы Markdown в файле ($1): начинаются (после пробелов) с | и содержат ещё |.
table_rows_in() {
  grep -nE '^[[:space:]]*\|.*\|' "$1" 2>/dev/null || true
}
