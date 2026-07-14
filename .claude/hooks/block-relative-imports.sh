#!/usr/bin/env bash
# PreToolUse(Edit|Write|MultiEdit): запрет относительных import в Dart-файлах.
# No-op для не-Dart (в доки-репозитории инертен, готов для кодового контекста).
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "${DIR}/lib/common.sh"

input="$(cat)"
fp="$(hook_file_path "$input")"
[ -n "$fp" ] || exit 0
case "$fp" in *.dart) ;; *) exit 0 ;; esac

# относительные импорты Dart: import '../...' или import './...'
if printf '%s' "$input" | grep -qE "import[[:space:]]+'\.\.?/"; then
  echo "block-relative-imports: относительный import в ${fp} запрещён — используйте package:-импорты." >&2
  exit 2
fi
exit 0
