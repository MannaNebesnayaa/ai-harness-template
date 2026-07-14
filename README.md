# ai-harness-template

Шаблон **AI-харнеса** для репозитория продуктовой документации (ТЗ, спеки, контекст) при работе с [Claude Code](https://claude.com/claude-code). Форкните или используйте как GitHub Template и адаптируйте под свой проект.

## Что внутри
- **`CLAUDE.md`** — точка входа для ИИ: контекст, дисциплина поиска, практики.
- **`.claude/rules/`** — правила (навигатор `_index`): search-first, formatting (без таблиц в AI-файлах), doc-ops, workflow.
- **`.claude/scripts/`** + **`Makefile`** — bash-инструменты: `docs-index` (индекс + `--search`), `lint-tables`, `new-doc`, `worktree`, `check-links`, `validate-harness`, `app-context`.
- **`.claude/agents/`** — субагенты: `tz-author`, `spec-discrepancy-checker`, `meeting-processor`, `backlog-groomer`, `app-context`.
- **`.claude/hooks/`** — `session-start` (ориентация + свежесть индекса), `block-tables` (запрет таблиц в AI-файлах), `block-relative-imports` (для кода).
- **`.claude/references/`** — справочники (`glossary`, `team`, `links`, `harness`, `setup`) + шаблоны вывода `out/`.
- **`templates/`** — скелеты документов (`tz`, `spec`, `meeting`, `note`).
- **`.claude/PROJECT_MAP.md`** — смысловая карта; **`feature-index.md`** генерируется (`make feature-index`).

## Быстрый старт
1. Форкните репозиторий (или «Use this template»).
2. Заполните места с пометкой `⚠️ PLACEHOLDER`: `CLAUDE.md`, `.claude/PROJECT_MAP.md`, `.claude/references/{glossary,team,links}.md`, `CONTRIBUTING.md`.
3. Соберите индекс и проверьте харнес:

       make feature-index
       make validate-ai

4. Внешние интеграции (MCP, секреты, claude-mem) — по `.claude/references/setup.md`.

## Принципы
- Экономия токенов: сначала индекс → скан оглавления → чтение (не читать файлы вслепую).
- Без таблиц в AI-файлах — списки и «`**Ключ:** значение`» (линтуется `make lint-tables`).
- Практики Workflow / Task / Core — в `.claude/rules/workflow.md`.

## Требования
- `bash` (3.2+), `git`, GNU `make`. Опционально: `jq` (настройка MCP), `ast-index` (навигация по коду).

## Лицензия
⚠️ PLACEHOLDER (например, MIT).
