#!/usr/bin/env bash
# Markdown を編集したら、textlint と Biome で自動修正し、残った指摘を Claude に返す
set -uo pipefail
source "$(dirname "$0")/lib.sh"

rel=$(target_markdown "$(hook_file_path)")
[[ -n "$rel" ]] || exit 0
cd "$CLAUDE_PROJECT_DIR" || exit 0

if [[ ! -x node_modules/.bin/textlint ]]; then
  echo "textlint が見つかりません。pnpm install を実行してください" >&2
  exit 1
fi

# 自動で直せるものを直す
run node_modules/.bin/textlint --fix "$rel" >/dev/null 2>&1
run node_modules/.bin/biome check --write "$rel" >/dev/null 2>&1

# 残った指摘があれば、終了コード 2 で Claude に返す
status=0
if ! out=$(run node_modules/.bin/textlint "$rel" 2>&1); then
  printf 'textlint の指摘が残っています(%s)。言い換えで直してください。\n%s\n' "$rel" "$out" >&2
  status=2
fi
if ! out=$(run node_modules/.bin/biome check "$rel" 2>&1); then
  printf 'Biome の指摘が残っています(%s)。\n%s\n' "$rel" "$out" >&2
  status=2
fi
exit "$status"
