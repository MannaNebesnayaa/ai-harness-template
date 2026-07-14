.PHONY: help docs-index feature-index validate-ai lint-tables check-links new-doc worktree
S := .claude/scripts

help:
	@echo "Цели харнеса:"
	@echo "  make docs-index      — собрать .claude/feature-index.md"
	@echo "  make feature-index   — то же (алиас)"
	@echo "  make validate-ai     — проверить харнес (для CI)"
	@echo "  make lint-tables     — запрет таблиц в AI-файлах"
	@echo "  make check-links     — битые относительные ссылки"
	@echo "  make new-doc type=tz name=\"Название\""
	@echo "  make worktree cmd=create branch=docs/foo"

docs-index:
	@bash $(S)/docs-index.sh

feature-index: docs-index

validate-ai:
	@bash $(S)/validate-harness.sh

lint-tables:
	@bash $(S)/lint-tables.sh

check-links:
	@bash $(S)/check-links.sh

new-doc:
	@bash $(S)/new-doc.sh $(type) "$(name)"

worktree:
	@bash $(S)/worktree.sh $(cmd) $(branch)
