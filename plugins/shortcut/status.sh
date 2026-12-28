#!/bin/bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
jq -cn --arg name "$HT_SHORTCUT" --arg label "$HT_LABEL" \
  '{icon:"calendar",text:$label,menu:{text:"Apple Shortcuts",actions:[{id:"run",title:$name}]}}'
