# Как вносить изменения в документацию

Все изменения — через Pull Request в `main` (история правок + ревью).

## Ветки
- `docs/<фича>` — новая документация или крупное обновление.
- `fix/docs-<описание>` — исправление расхождения кода и доки.
- `update/docs-<описание>` — мелкие правки, уточнения.

Параллельные ветки: `.claude/scripts/worktree.sh create <branch>`.

## Коммиты (Conventional Commits)
`docs: <действие> <что>` — например `docs: добавлено ТЗ «…»`.

## Файлы
- `tz/` — исходные технические задания от аналитика.
- `specs/` — актуальные спецификации (правят разработчики/QA через PR).
- Новый документ: `.claude/scripts/new-doc.sh <tz|spec|meeting|note> "<название>"` (шаблоны в `templates/`).

## Changelog
При исправлении расхождения — запись в [changelog/CHANGELOG.md](changelog/CHANGELOG.md):
- `## YYYY-MM-DD`
- `- [specs/файл.md] Описание (@автор) — PR #номер`

## Ревью
⚠️ PLACEHOLDER: назначьте ревьюеров/ассайни своего проекта (например, через `.github/CODEOWNERS`). Мерж после одного approve; ветка удаляется после мержа.

## AI-харнес
Точка входа — [CLAUDE.md](CLAUDE.md); инструменты — `make` (`feature-index`, `validate-ai`, `lint-tables`, `check-links`, `new-doc`, `worktree`); карта — [.claude/references/harness.md](.claude/references/harness.md).
