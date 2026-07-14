# Карта AI-харнеса (structure for AI)

Что и где в настройке ИИ этого репозитория. Обновлять при изменениях.

## Проектный слой (в git)
- **`CLAUDE.md`** — точка входа: контекст, дисциплина поиска, практики.
- **`.claude/rules/`** — правила (навигатор `_index.md`): search-first, formatting, doc-ops, workflow.
- **`.claude/scripts/`** — bash-инструменты (см. ниже) + общая `lib/common.sh`.
- **`.claude/references/`** — справочники (glossary, team, links, setup, этот файл) и шаблоны вывода `out/`.
- **`.claude/agents/`** — проектные субагенты.
- **`.claude/commands/`** — слэш-команды проекта (опционально).
- **`.claude/hooks/`** — хуки проекта (session-start, block-tables, block-relative-imports).
- **`.claude/PROJECT_MAP.md`**, **`.claude/feature-index.md`** — карта и авто-индекс.
- **`templates/`** — шаблоны документов; **`Makefile`** — цели; **`.mcp.json`** — MCP (из `.mcp.json.example`).

## Скрипты
- `docs-index.sh` — индекс + `--search`.
- `lint-tables.sh` — запрет таблиц в AI-файлах.
- `new-doc.sh` — скаффолд документа из шаблона.
- `worktree.sh` — обёртка git worktree.
- `check-links.sh` — битые относительные ссылки.
- `validate-harness.sh` — валидатор харнеса (`make validate-ai`).
- `app-context.sh` — доступ к коду кодового репозитория (ast-index).

## Персональный слой (вне git)
- `.claude/tasks/` — `todo.md`, `lessons.md` (цикл самоулучшения).
- `.claude/settings.local.json` — локальные permissions.

## Глобальный слой (`~/.claude`, вне репозитория)
⚠️ PLACEHOLDER: зависит от вашей настройки — глобальные плагины, MCP-серверы и хуки (`~/.claude/settings.json`, `~/.claude.json`). Проектный харнес мержится поверх глобального аддитивно.

## MCP-инструменты (если настроены)
- `mcp__Confluence__*` — вики (read).
- `mcp__gitlab__*` — код репозитория (read-only).
