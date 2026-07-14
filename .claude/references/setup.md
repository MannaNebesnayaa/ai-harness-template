# Настройка внешних интеграций (выполнить вручную)

Части харнеса, требующие секретов или интерактивных действий. Секреты — только через переменные окружения, никогда в файлы. Claude Code раскрывает `${VAR}` и `${VAR:-default}` в `.mcp.json` и `~/.claude.json`. Важно: если переменной нет и нет дефолта — Claude Code не распарсит конфиг, поэтому используем форму с дефолтом `${VAR:-}`.

## 1. GitLab MCP (доступ к коду, read-only) — если есть кодовый репозиторий
1. Создай PAT со scope `read_api` (и `read_repository`): `https://YOUR_GITLAB_HOST/-/user_settings/personal_access_tokens`.
2. В `~/.zshrc`: `export GITLAB_PAT=<токен>`, затем новый терминал (или `source ~/.zshrc`).
3. `cp .mcp.json.example .mcp.json` и укажи свой `GITLAB_API_URL` (`https://<host>/api/v4`). Токен — через `${GITLAB_PAT:-}`. При self-signed сертификате добавь `"GITLAB_SKIP_TLS_VERIFY": "true"`.
4. Перезапусти Claude Code — появится сервер `gitlab` (`mcp__gitlab__*`).

Примечание: без заданного `GITLAB_PAT` сервер поднимется, но запросы будут падать по авторизации (сигнал задать токен); парсинг конфига не ломается благодаря `:-`.

(опц.) ast-index по коду: `export CODE_REPO=/путь/к/локальному/клону`, собери в нём ast-index, затем структурные запросы через `.claude/scripts/app-context.sh symbol <Символ>`.

## 2. claude-mem (память между сессиями, без OpenClaw) — опционально
Ставить scoped — легко откатить. **Не запускать** `openclaw.sh`. Делать **после** выноса секретов (иначе память может «поймать» токен из I/O).
- `/plugin marketplace add thedotmack/claude-mem`, затем `/plugin install claude-mem`.
- Альтернатива: `npx claude-mem install`.

Приватность: claude-mem пишет наблюдения после каждого вызова инструмента и отправляет их провайдеру для сжатия; данные — локально в `~/.claude-mem/`. Чувствительный текст в диалоге оборачивай в `<private>…</private>`. Откат — удалить плагин через `/plugin`.

## 3. Секреты MCP через переменные окружения (пример)
Не храни токены литералом в конфиге. Если сервер настроен в `~/.claude.json`, вынеси токен в env-ссылку (правку делай при **закрытом** Claude Code — иначе перезапись):
```
jq '.mcpServers.<SERVER>.env.<TOKEN_KEY> = "${<TOKEN_ENV>:-}"' ~/.claude.json > ~/.claude.json.tmp && mv ~/.claude.json.tmp ~/.claude.json
```
Значение — в `~/.zshrc` (`export <TOKEN_ENV>='…'`, в одинарных кавычках). Перезапусти Claude Code и проверь, что сервер поднялся.
