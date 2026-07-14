#!/usr/bin/env bash
# Hook: SessionStart — держит навигационные индексы свежими и даёт краткую ориентацию.
# Graceful no-op, всегда exit 0. Регенерация — тихо (stderr); ориентация — в stdout
# (для SessionStart stdout добавляется в контекст сессии, поэтому чат сразу видит индекс).

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$ROOT" || exit 0

# 1) feature-index.md (авто ground-truth): регенерировать, если отсутствует или устарел
#    относительно specs/ и tz/. PROJECT_MAP.md НЕ трогаем — это смысловая карта агента.
IDX=".claude/feature-index.md"
GEN=".claude/scripts/docs-index.sh"
if [ -x "$GEN" ]; then
  if [ ! -f "$IDX" ] || [ -n "$(find specs tz -name '*.md' -newer "$IDX" -print -quit 2>/dev/null)" ]; then
    bash "$GEN" >/dev/null 2>&1 || true
  fi
fi

# 2) ast-index кодового репо: инкрементально обновить, если настроен CODE_REPO
#    и индекс уже построен. Не строим с нуля на старте (это долго) — только update.
if command -v ast-index >/dev/null 2>&1 && [ -n "${CODE_REPO:-}" ] && [ -d "${CODE_REPO}" ]; then
  ( cd "$CODE_REPO" && ast-index stats >/dev/null 2>&1 && ast-index update >/dev/null 2>&1 ) || true
fi

# 3) Ориентация в stdout — чтобы чат сразу опирался на свежий индекс.
cat <<'TXT'
[HARNESS] Репозиторий документации. Контекст читай через .claude/feature-index.md
(каталог ТЗ/спек — обновлён этим хуком) и .claude/PROJECT_MAP.md (смысловая карта фич).
Правила: .claude/rules/_index.md. Инструменты: make feature-index | validate-ai | new-doc | check-links.
Без таблиц в AI-файлах.
TXT

exit 0
