# CLAUDE.md — ⚠️ PLACEHOLDER: НАЗВАНИЕ ПРОЕКТА

> ⚠️ PLACEHOLDER: замените заголовок и описание на свой проект. Это шаблон AI-харнеса для репозитория продуктовой документации при работе с Claude Code.

Репозиторий продуктовой документации: ТЗ, спеки, встречи, заметки, контекст продукта. Если код приложения — в отдельном репозитории, см. «Код приложения».

**Язык:** ⚠️ PLACEHOLDER — язык документации (напр. русский). Отвечай и пиши на нём.

## С чего начинать (дисциплина поиска)
1. `.claude/feature-index.md` — каталог всех ТЗ/спек (авто, `make feature-index`).
2. `.claude/PROJECT_MAP.md` — смысловая карта: граф фич, «где что лежит».
3. Полнотекстовый поиск: `.claude/scripts/docs-index.sh --search "<term>"`.
4. Только потом читай файл — сперва оглавление, затем нужный раздел.

Подробно — [.claude/rules/search-first.md](.claude/rules/search-first.md).

## Карта репозитория
Командное (в git):
- `context/` — контекст продукта (видение, метрики, команда).
- `specs/` — актуальные спеки.
- `tz/` — исходные ТЗ.
- `changelog/` — журнал расхождений кода и доки.
- `templates/` — шаблоны документов.
- `.claude/` — харнес: правила, скрипты, референсы, агенты.

Персональное (вне git): `meetings/`, `notes/`, `.claude/tasks/`.

## Правила (подгружай по необходимости)
Навигатор — [.claude/rules/_index.md](.claude/rules/_index.md): search-first, formatting, doc-ops, workflow.

## Практики (кратко; детали в workflow.md)
- **Plan-mode** для нетривиального (3+ шага); если пошло не так — стоп и перепланируй.
- **Субагенты** для ресёрча и параллели; один агент — одна задача.
- **Задачи** — в `.claude/tasks/todo.md`; **уроки** после правок — в `.claude/tasks/lessons.md`.
- **Проверка до «готово»**: `make validate-ai` и реальный вывод, а не на словах.
- **Простота и элегантность**: минимум изменений, корневая причина, без заплаток.

## Инструменты (bash, через make)
- `make feature-index` — пересобрать индекс.
- `make validate-ai` — проверить харнес (для CI).
- `make lint-tables` — запрет таблиц в AI-файлах.
- `make check-links` — битые относительные ссылки.
- `make new-doc type=tz name="Название"` — новый документ из шаблона.
- `make worktree cmd=create branch=docs/foo` — параллельная ветка.

## Код приложения (опционально)
Если есть отдельный кодовый репозиторий:
- `.claude/scripts/app-context.sh <symbol|usages|outline|search> ...` — ast-index по клону (путь в переменной `CODE_REPO`).
- GitLab MCP (`mcp__gitlab__*`) — read-only доступ к коду/MR/issue; настройка — `.claude/references/setup.md`.

## Форматирование
Без таблиц в AI-файлах (этот файл, `rules`, `references`, `templates`) — списки и «`**Ключ:** значение`». Плейсхолдеры — `⚠️ PLACEHOLDER`. Детали — [formatting.md](.claude/rules/formatting.md).
