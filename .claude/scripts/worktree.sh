#!/usr/bin/env bash
# Обёртка git worktree. Деревья создаются в ../<repo>-worktrees/<branch>.
# Использование: worktree.sh [list|create <branch>|remove <branch>]
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

cmd="${1:-list}"
base="$(dirname "$REPO_ROOT")/$(basename "$REPO_ROOT")-worktrees"

case "$cmd" in
  list)
    git -C "$REPO_ROOT" worktree list ;;
  create)
    branch="${2:-}"; [ -n "$branch" ] || die "Использование: worktree.sh create <branch>"
    path="${base}/${branch}"
    mkdir -p "$(dirname "$path")"
    if git -C "$REPO_ROOT" show-ref --verify --quiet "refs/heads/${branch}"; then
      git -C "$REPO_ROOT" worktree add "$path" "$branch"
    else
      git -C "$REPO_ROOT" worktree add "$path" -b "$branch"
    fi
    log "Worktree: $path (ветка $branch)" ;;
  remove)
    branch="${2:-}"; [ -n "$branch" ] || die "Использование: worktree.sh remove <branch>"
    git -C "$REPO_ROOT" worktree remove "${base}/${branch}"
    log "Удалён worktree: ${base}/${branch}" ;;
  *)
    die "Неизвестная команда: $cmd (list|create|remove)" ;;
esac
