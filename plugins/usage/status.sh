#!/bin/bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
export LC_ALL=C
case "$HT_MODE" in
  claude) cli=ccusage; icon=coins ;;
  codex) cli=ccusage-codex; icon=brain ;;
  tokens)
    [[ "$HT_TARGET" =~ ^[1-9][0-9]{0,14}$ ]] || { echo 'Enter a positive token target.' >&2; exit 1; }
    ccusage blocks --active --json | jq -ce --argjson target "$HT_TARGET" '
      if .blocks == [] then {text:"Idle",icon:"percent"}
      else ((.blocks[0].totalTokens | numbers) / $target * 100) as $p |
        {text:(($p|round|tostring)+"%"), icon:"percent",
         icon_color:(if $p >= 90 then "#ef4444" elif $p >= 70 then "#f59e0b" else "#22c55e" end)}
      end'
    exit ;;
  *) echo 'Choose claude, codex or tokens.' >&2; exit 1 ;;
esac
today=$(/bin/date +%Y-%m-%d)
cost=$("$cli" daily --json | jq -er --arg day "$today" '
    .daily | arrays | map(select(.date == $day)) |
    if length == 0 then 0 else .[0].totalCost | numbers end')
printf '{"text":"$%.2f","icon":"%s"}\n' "$cost" "$icon"
