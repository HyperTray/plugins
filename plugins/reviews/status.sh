#!/bin/bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
export GH_PROMPT_DISABLED=1
gh search prs --review-requested=@me --state=open --limit 100 --json number \
  --jq '{text:(if length == 100 then "100+" else length|tostring end),icon:"git-pull-request"}'
